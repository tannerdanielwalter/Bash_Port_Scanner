#!/bin/bash

# To Use: ./port_scanner.sh IP_Address Starting_Port Ending_Port
HOST=$1
START_PORT=$2
END_PORT=$3

echo "Scanning $HOST from $START_PORT to $END_PORT"

# Loop for port range iteration
for ((port=$START_PORT; port<=$END_PORT; port++))
do
# Timeout to move on quickly and includes the use of Bash/Linux special TCP write file /dev/tcp/
(timeout 1 bash -c "echo > /dev/tcp/$HOST/$port" 2>/dev/null &&
echo "Port $port is open.")
done
wait
echo "Port scan is done."
