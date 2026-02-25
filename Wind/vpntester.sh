#!/bin/bash

# 1. Get speed stats (runs for 1 second)
SPEED_DATA=$(speedify_cli stats 1 | jq -s -c '
  map(select(length == 2 and .[0] == "connection_stats"))
  | .[-1][1].connections
  | map(select(.connected == true and .protocol != "proxy"))
  | map({key: .adapterID, value: .})
  | from_entries
')

# 2. Get adapter info, merge with speed, and formatting as JSON
speedify_cli show adapters | jq -c --argjson speeds "$SPEED_DATA" '
    [
        .[] |
        # --- Naming Logic (Same as yours) ---
        (if .name == "enp0s26u1u2" then "USB"
         elif .name == "enp3s0" then "Ethernet"
         elif .name == "wlan0" then "wifi"
	 elif .name == "KaeloPhon Cellular" then "Kael"
	 elif .name == "KaeloPhon" then "Kael"
	 elif .name | startswith("iPhone") then "Extra"
         else .name end) as $friendlyName |

        # --- Filter: Keep only the ones we care about ---
        select($friendlyName == "USB" or $friendlyName == "Ethernet" or $friendlyName == "wifi" or $friendlyName == "Kael") |

        # --- Speed Calculation ---
        ($speeds[.adapterID] // $speeds[.name] // {receiveBps:0}) as $s |
        (($s.receiveBps // 0) / 8 / 1024 | floor ) as $downKB | 

        # --- Sorting Order ---
        (if $friendlyName == "USB" then 1
         elif $friendlyName == "Ethernet" then 2
         elif $friendlyName == "wifi" then 3
         elif $friendlyName == "Kael" then 4
         elif $friendlyName == "Extra" then 5
         else 99 end) as $sortOrder |

        {
            name: $friendlyName,
            state: .state,
            speed: $downKB,
            order: $sortOrder
        }
    ] | sort_by(.order)
'

