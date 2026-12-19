#!/bin/sh
adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
adb shell cat /sdcard/ui.xml > /tmp/ui.xml 2>/dev/null
TXT="$1"
LINE=$(grep -o "text=\"$TXT\"[^>]*bounds=\"\[[0-9]*,[0-9]*\]\[[0-9]*,[0-9]*\]\"" /tmp/ui.xml | head -1)
if [ -z "$LINE" ]; then echo "NOTFOUND:$TXT"; exit 1; fi
B=$(echo "$LINE" | sed -n 's/.*bounds="\[\([0-9]*\),\([0-9]*\)\]\[\([0-9]*\),\([0-9]*\)\]".*/\1 \2 \3 \4/p')
X1=$(echo $B | cut -d' ' -f1)
Y1=$(echo $B | cut -d' ' -f2)
X2=$(echo $B | cut -d' ' -f3)
Y2=$(echo $B | cut -d' ' -f4)
X=$(( (X1+X2)/2 ))
Y=$(( (Y1+Y2)/2 ))
echo "TAP:$TXT at $X,$Y"
adb shell input tap "$X" "$Y"
