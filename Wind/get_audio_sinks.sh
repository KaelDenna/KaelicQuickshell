#!/usr/bin/env bash

get_sink() {
    local search_term="$1"
    local label="$2"

    local line=$(wpctl status |
        sed -n '/Sinks:/,/^[^[:space:]]/p' |
        grep '│' |
        grep -F "$search_term" |
        head -n1)

    [[ -z "$line" ]] && return

    local id=$(echo "$line" | grep -oP '^\s*│\s*\*?\s*\K[0-9]+')
    local vol=$(echo "$line" | grep -oP 'vol: \K[0-9.]+')
    [[ -z "$vol" ]] && vol="0.00"

    local muted=false
    [[ "$line" == *MUTED* ]] && muted=true

    local default=false
    [[ "$line" == *\* ]] && default=true

    echo "{\"id\":$id,\"label\":\"$label\",\"volume\":$vol,\"muted\":$muted,\"default\":$default}"
}

sink1=$(get_sink "Pro [vol:" "Speaker 1")
sink2=$(get_sink "Pro 7" "Speaker 2")

if [[ -n "$sink1" && -n "$sink2" ]]; then
    echo "[$sink1,$sink2]"
elif [[ -n "$sink1" ]]; then
    echo "[$sink1]"
elif [[ -n "$sink2" ]]; then
    echo "[$sink2]"
else
    echo "[]"
fi
