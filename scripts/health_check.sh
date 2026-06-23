#!/bin/bash

echo "===== Server Health Report =====" >> ../logs/server_health.log

date >> ../logs/server_health.log

echo "Hostname:" >> ../logs/server_health.log
hostname >> ../logs/server_health.log

echo "Kernel Version:" >> ../logs/server_health.log
uname -r >> ../logs/server_health.log

echo "CPU Load:" >> ../logs/server_health.log
uptime >> ../logs/server_health.log

echo "Disk Usage:" >> ../logs/server_health.log
df -h / >> ../logs/server_health.log

echo "Memory Usage:" >> ../logs/server_health.log
free -h >> ../logs/server_health.log

echo "Nginx Status:" >> ../logs/server_health.log
systemctl is-active nginx >> ../logs/server_health.log

echo "===============================" >> ../logs/server_health.log
