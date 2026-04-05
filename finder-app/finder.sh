#!/bin/sh

if [ $# -ne 2 ]; then
    echo "Usage ./finder.sh <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
if [ ! -d ${filesdir} ]; then
    echo "Files directory `${filesdir}` - is not a directory"
    exit 1
fi


searchstr=$2
grep -R --count "$searchstr" $filesdir | awk -F: '{total += 1} {sum += $2} END {print "The number of files are " total " and the number of matching lines are " sum}'
