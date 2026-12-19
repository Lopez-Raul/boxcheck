#!/bin/bash

# netinfo.sh: this box's network identity

width=45

line()   { printf '%*s\n' "$width" '' | tr ' ' '-'; }
center() { printf '%*s\n' $(( (width + ${#1}) / 2 )) "$1"; }
row()    { printf '%-10s %s\n' "$1:" "$2"; }

center "NET-INFO"
line
row "Host"    "$(hostname)"
row "IP"      "$(hostname -I | awk '{print $1}')"
row "Gateway" "$(ip route | awk '/^default/ {print $3}')"
row "DNS"     "$(resolvectl status | awk '/^Current/ {print $4}')"
row "Procs"   "$(ps -e --no-headers | wc -l)"
line
