#!/bin/sh
# Stamp a new build id into index.html and version.txt (run before each commit).
v=$(date +%s)
sed -i "s/^const BUILD = '[^']*';/const BUILD = '$v';/" index.html
echo "$v" > version.txt
