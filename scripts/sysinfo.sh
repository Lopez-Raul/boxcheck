#!/bin/bash

# sysinfo.sh: who am i, and what is this box? 

width=45

line()   { printf '%*s\n' "$width" '' | tr ' ' '-'; }
center() { printf '%*s\n' $(( (width + ${#1}) / 2 )) "$1"; }
row()    { printf '%-10s %s\n' "$1:" "$2"; }

center "SYSTEM-INFO"
line
row "Kernel" "$(uname -sr)"
row "Uptime" "$(uptime -p)"
row "Memory" "$(free -h | awk '/^Mem:/ {print $7 " available of " $2}')"
row "User"   "$(id -un) (uid $(id -u), groups: $(id -Gn))"
line
