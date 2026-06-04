#!/bin/bash

echo " -----------------------------------------------------"
echo "      PROLEAP SERVER AUDIT REPORT                     "
echo " -----------------------------------------------------"

echo ""
echo "1.HOSTNAME"
echo " -----------------------------------------------------"
hostname

echo ""
echo "2. CURRENT USER"
echo " -----------------------------------------------------"
whoami

echo ""
echo "3. PRESENT WORKING DIRECTORY"
echo " -----------------------------------------------------"
pwd

echo ""
echo "4. DATE AND TIME"
echo " -----------------------------------------------------"
date

echo ""
echo "5. SYSTEM UPTIME"
echo " -----------------------------------------------------"
uptime

echo ""
echo "6. DISK USAGE"
echo " -----------------------------------------------------"
df -h

echo ""
echo "7. MEMORY USAGE"
echo " -----------------------------------------------------"
free -h

echo ""
echo " -----------------------------------------------------"
echo "8. Top 5 Memory Consuming Processes:"
ps aux  --sort=-%mem | head -6

echo ""
echo " -----------------------------------------------------"
echo "9. NGINX SERVICE STATUS"
systemctl status nginx

echo ""
echo " -----------------------------------------------------"
echo "10. LISTENING PORTS"
ss -tulnp 2>/dev/null | head -10

echo ""
echo " -----------------------------------------------------"
echo "11. LOCALHOST CURL TEST"
curl localhost 2>/dev/null || echo "localhost web service not responding"

echo ""
echo " -----------------------------------------------------"
echo "           SERVER AUDIT COMPLETED                     "
echo " -----------------------------------------------------"
