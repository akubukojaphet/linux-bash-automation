#!/bin/bash

THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ $USAGE -gt $THRESHOLD ]; then
    echo "Warning: Disk usage is above 80%. Current usage: $USAGE%"
else
    echo "Disk usage is healthy: $USAGE%"
fi
