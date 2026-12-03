key=$$

yad --plug="$key" --tabnum=1 \
    --info \
    --title="Panel 1" \
    --text="this is the left panel" &

yad --plug="$key" --tabnum=2 \
    --info \
    --title="Panel 2" \
    --text="this is the right panel" &

yad --paned \
    --key="$key" \
    --orient=hor \
    --title="SysInfo" \
    --width=600 \
    --height=300