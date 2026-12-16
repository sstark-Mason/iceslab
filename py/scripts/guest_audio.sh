#!/bin/bash
# Set the guest's audio to 0% and muted. Run as the guest at login by
# guest-session-management.service, which starts before the audio device is
# ready, so wait for it (up to 60 seconds).
SINK=@DEFAULT_AUDIO_SINK@

for _ in {1..60}; do
    # auto_null is PipeWire's placeholder while there is no real device
    info=$(timeout 5 wpctl inspect "$SINK" 2>/dev/null)
    if [[ $info == *node.name* && $info != *auto_null* ]] &&
        wpctl set-volume "$SINK" 0 && wpctl set-mute "$SINK" 1; then
        exit 0
    fi
    sleep 1
done
echo "no audio device after 60 seconds; volume not set" >&2
exit 1
