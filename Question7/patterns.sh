#!/bin/bash

input="input.txt"
outdir="outputs"

mkdir -p "$outdir"

> "$outdir/vowels.txt"
> "$outdir/consonants.txt"
> "$outdir/mixed.txt"

tr -cs 'A-Za-z' '\n' < "$input" | tr 'A-Z' 'a-z' | while read word
do
    if [[ "$word" =~ ^[aeiou]+$ ]]; then
        echo "$word" >> "$outdir/vowels.txt"
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyz]+$ ]]; then
        echo "$word" >> "$outdir/consonants.txt"
    elif [[ "$word" =~ ^[bcdfghjklmnpqrstvwxyz] ]]; then
        echo "$word" >> "$outdir/mixed.txt"
    fi
done

echo "Pattern separation completed."
