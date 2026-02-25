#!/bin/bash

OUTPUT=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
VOL=$(echo "$OUTPUT" | awk '{print int($2 * 100)}')
if [[ "$OUTPUT" == *"[MUTED]"* ]]; then
	MUTE="true"
else
	MUTE="false"
fi

