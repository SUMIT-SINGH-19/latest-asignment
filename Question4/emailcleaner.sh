#!/bin/bash

# Check if emails.txt exists
if [ ! -f emails.txt ]; then
    echo "Error: emails.txt not found"
    exit 1
fi

# Extract valid emails (letters+digits@letters.com)
grep -E '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt | sort | uniq > outputs/valid.txt

# Extract invalid emails
grep -v -E '^[a-zA-Z0-9]+@[a-zA-Z]+\.com$' emails.txt > outputs/invalid.txt

echo "Email processing completed."
