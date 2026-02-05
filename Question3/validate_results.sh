#!/bin/bash

fail_one=0
pass_all=0

while IFS=',' read roll name m1 m2 m3
do
    fails=0

    [ "$m1" -lt 33 ] && fails=$((fails+1))
    [ "$m2" -lt 33 ] && fails=$((fails+1))
    [ "$m3" -lt 33 ] && fails=$((fails+1))

    if [ "$fails" -eq 1 ]; then
        echo "Failed in exactly one subject: $name"
        fail_one=$((fail_one+1))
    elif [ "$fails" -eq 0 ]; then
        echo "Passed all subjects: $name"
        pass_all=$((pass_all+1))
    fi
done < marks.txt

echo "----------------------"
echo "Count (Failed in one subject): $fail_one"
echo "Count (Passed all subjects): $pass_all"
