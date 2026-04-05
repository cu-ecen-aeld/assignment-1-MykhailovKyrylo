#!/bin/sh

if [ $# -ne 2 ]
then
    echo "Usage: ./write,sh <writefile> <writestr>"
    exit 1
fi

writefile=$1
mkdir -p "$(dirname "$writefile")" && touch "$writefile"
if [ ! -f $writefile ]
then
    echo "Can't create file at $writefile"
    exit 1
fi

writestr=$2
echo $writestr > $writefile
if [ $? -ne 0 ]
then
    echo "Can't write to file $writefile"
    exit 1
fi
