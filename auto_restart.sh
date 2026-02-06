#!/bin/bash

echo "$(date) - script executed" >> logs/health.log

systemctl is-active cron >/dev/null 2>&1
service_status=$?
pgrep -x cron >/dev/null 2>&1
process_status=$?
echo "$(date) - cron service status codes: systemd=$service_status process=$process_status" >> logs/health.log


if [ $service_status -ne 0 ] && [ $process_status -ne 0 ]; then
   echo "$(date) - cron inactive, attempting restart" >> logs/health.log
   sudo systemctl start cron
   systemctl is-active cron >/dev/null 2>&1
   restart_status=$?
   echo "$(date) - cron status after restart: $restart_status" >> logs/health.log
   [ "$restart_status" -eq 0 ] && exit 1 || exit 2


elif [ $service_status -ne 0 ] || [ $process_status -ne 0 ]; then
   echo "$(date) - WARN | Gate mismatch detected. systemd=$service_status process=$process_status. No restart performed." >> logs/health.log
   exit 0

else
   echo "$(date) - cron healthy. systemd=$service_status process=$process_status. No action required." >> logs/health.log
   exit 0

fi


