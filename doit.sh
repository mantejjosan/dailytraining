cd ~/Downloads/trainingreport/dailytraining/days

# 1. Rename existing training files backwards from 23 down to 1
# Maps 23 weekday files to their calendar offset positions from June 22 to July 22
declare -A map_old_to_new
train_day=0
current_date="2026-06-22"

for i in {1..31}; do
    dow=$(date -d "$current_date" +%u) # 1=Mon, 7=Sun
    if [ "$dow" -le 5 ]; then
        train_day=$((train_day + 1))
        map_old_to_new[$train_day]=$i
    fi
    if [ "$train_day" -ge 23 ]; then
        break
    fi
    current_date=$(date -d "$current_date + 1 day" +%Y-%m-%d)
done

for t in $(seq 23 -1 1); do
    old_name=$(printf "day%02d.md" "$t")
    new_day="${map_old_to_new[$t]}"
    new_name=$(printf "day%02d.md" "$new_day")
    
    if [ -f "$old_name" ]; then
        mv "$old_name" "$new_name"
    fi
done

# 2. Touch/create all days from day01.md to day31.md (June 22, 2026 to July 22, 2026)
start_date="2026-06-22"

for i in {1..31}; do
    filename=$(printf "day%02d.md" "$i")
    
    # Calculate the exact date for this file
    day_date=$(date -d "$start_date + $((i - 1)) days" +"%Y-%m-%d")
    
    # Create empty file for missing days (saturdays/sundays) without overwriting existing files
    if [ ! -f "$filename" ]; then
        touch "$filename"
    fi
    
    # Set Modification Date (mtime) and Access Date (atime) to 8:00 PM on the respective date
    touch -m -a -d "${day_date} 20:00:00" "$filename"
done
