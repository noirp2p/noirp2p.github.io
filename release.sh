#!/bin/sh
# Запускать перед каждым коммитом index.html: новый номер версии в странице и в version.txt
set -e
cd "$(dirname "$0")"
v=$(date +%s)
sed -i "s/^const VER='[0-9]*';/const VER='$v';/" index.html
grep -q "^const VER='$v';" index.html
echo "$v" > version.txt
