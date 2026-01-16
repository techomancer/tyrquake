#!/bin/bash

{
    sleep 2
    echo "root"
    sleep 1
    echo "p00pp00p"
    sleep 1
    echo "cd /root/tyrquake/irix"
    sleep 1
    echo "make"
    sleep 60
    echo "exit"
} | telnet octopus
