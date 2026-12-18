#!/bin/sh
# Fails when the "N contributions" line above the Open Source Highlights table
# differs from the number of rows in that table. A rounded "N+ contributions" is a floor:
# it fails only when the table has fewer than N rows. Usage: check-contribution-count.sh [README.md]
awk '
  /^## / { in_section = /Open Source Highlights/; next }
  !in_section { next }
  match($0, /^[0-9]+\+? contributions/) { stated = substr($0, 1, RLENGTH) + 0; floor = substr($0, 1, RLENGTH) ~ /\+/ }
  /^\| / { rows++ }
  END {
    rows -= 2 # header and separator
    if (stated == "") { print "no \"N contributions\" line in Open Source Highlights"; exit 1 }
    if (floor ? rows < stated : stated != rows) { printf "README says %d%s contributions, but the table has %d rows\n", stated, floor ? "+" : "", rows; exit 1 }
    printf "%d%s contributions match %d rows\n", stated, floor ? "+" : "", rows
  }
' "${1:-README.md}"
