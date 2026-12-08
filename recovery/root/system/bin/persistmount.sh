#!/system/bin/sh
# mount persist read-only (never read-write: Trustonic could reformat it)
DEV=/dev/block/by-name/persist
MNT=/mnt/vendor/persist
i=0
while [ ! -e "$DEV" ] && [ $i -lt 60 ]; do sleep 1; i=$((i + 1)); done
if [ ! -e "$DEV" ]; then echo "PERSIST: $DEV not found" > /dev/kmsg; exit 0; fi
mkdir -p "$MNT"
for t in ext4 f2fs; do
  if mount -t $t -o ro "$DEV" "$MNT" 2>/dev/null; then
    echo "PERSIST: mounted $DEV as $t (ro) on $MNT" > /dev/kmsg
    ls "$MNT" | while IFS= read -r l; do echo "PERSIST: $l" > /dev/kmsg; done
    setprop ctl.start mobicore
    echo "PERSIST: mobicore start requested" > /dev/kmsg
    exit 0
  fi
done
echo "PERSIST: could not mount $DEV as ext4 or f2fs" > /dev/kmsg
