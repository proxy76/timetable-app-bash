#!/bin/bash

SCHEDULE_FILE="my_schedule.txt"

if [ ! -f "$SCHEDULE_FILE" ]; then
	echo "Error: Schedule file not found"
fi

mapfile -t TIMETABLE < <(grep -vE "^\s*#|^\s*$" "$SCHEDULE_FILE")


#TIMETABLE=(
#	"WED:12:PL:Lab"
#	"WED:14:LA:Seminar"
#	"WED:19:OS:Lab"
#)

NOW_DAY=$(date +%a | tr '[:lower:]' '[:upper:]')
NOW_HOUR=$(date +%H)

NOW_HOUR_INT=$((10#$NOW_HOUR))

echo "Checking schedule for $NOW_DAY, $(date +'%Y-%m-%d %H:%M')..."
echo "Today's remaining classes:"

found=0

for entry in "${TIMETABLE[@]}"; do
	IFS=':' read -r entry_day entry_hour entry_subject entry_type <<< "$entry"
	entry_hour_int=$((10#$entry_hour))

	if [ "$entry_day" == "$NOW_DAY" ]; then
		if [ "$entry_hour_int" -ge "$NOW_HOUR_INT" ]; then
			echo "[$entry_hour:00] $entry_subject ($entry_type)"
			found=1
		fi
	fi
done

if [ $found -eq 0 ]; then
	echo "No more classes today :)"
fi
