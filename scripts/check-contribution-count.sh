#!/bin/sh
# Fails when the "N contributions" line above the Open Source Highlights table
# differs from the number of rows in that table. Usage: check-contribution-count.sh [README.md]
awk '
  /^## / { in_section = /Open Source Highlights/; next }
  !in_section { next }
  match($0, /^[0-9]+ contributions/) { stated = substr($0, 1, RLENGTH) + 0 }
  /^\| / { rows++ }
  END {
    rows -= 2 # header and separator
    if (stated == "") { print "no \"N contributions\" line in Open Source Highlights"; exit 1 }
    if (stated != rows) { printf "README says %d contributions, but the table has %d rows\n", stated, rows; exit 1 }
    printf "%d contributions match %d rows\n", stated, rows
  }
' "${1:-README.md}"
