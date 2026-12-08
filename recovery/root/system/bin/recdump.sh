#!/system/bin/sh
# dump TWRP log lines into the kernel log, at 5, 15 and 40 s after boot
n=0
for t in 5 10 25; do
  sleep $t
  n=$((n + 1))
  echo "RECDUMP[$n] ---- begin" > /dev/kmsg
  if [ -f /tmp/recovery.log ]; then
    tail -n 60 /tmp/recovery.log | while IFS= read -r l; do echo "RECDUMP: $l" > /dev/kmsg; done
  else
    echo "RECDUMP: no /tmp/recovery.log" > /dev/kmsg
  fi
  ps -A 2>/dev/null | grep -E "recovery|keystore|mcDriver|keymaster|hwservice" | while IFS= read -r l; do echo "RECDUMP ps: $l" > /dev/kmsg; done
  echo "RECDUMP[$n] ---- end" > /dev/kmsg
done
