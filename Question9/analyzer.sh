#!/bin/bash

input="data.txt"
output="outputs/result.txt"

echo "Item-wise total values:" > "$output"

awk '
{
    sum[$1] += $2
}
END {
    for (item in sum)
        print item, sum[item]
}
' "$input" >> "$output"

echo "Analysis completed. Output saved to outputs/result.txt"
