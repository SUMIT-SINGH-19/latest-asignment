#!/bin/bash

dirA="dirA"
dirB="dirB"

echo "Files only in dirA:"
ls "$dirA" | grep -vxFf <(ls "$dirB")

echo
echo "Files only in dirB:"
ls "$dirB" | grep -vxFf <(ls "$dirA")

echo
echo "Files in both directories with content comparison:"

for file in $(ls "$dirA"); do
    if [ -f "$dirB/$file" ]; then
        cmp -s "$dirA/$file" "$dirB/$file"
        if [ $? -eq 0 ]; then
            echo "$file : SAME content"
        else
            echo "$file : DIFFERENT content"
        fi
    fi
done
