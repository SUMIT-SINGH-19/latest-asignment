#!/bin/bash

# Convert input to lowercase
words=$(tr 'A-Z' 'a-z' < input.txt)

# Only vowels
echo "$words" | grep -E '^[aeiou]+$' > outputs/vowels.txt

# Only consonants
echo "$words" | grep -E '^[bcdfghjklmnpqrstvwxyz]+$' > outputs/consonants.txt

# Mixed (both vowels & consonants, starting with consonant)
echo "$words" | grep -E '^[bcdfghjklmnpqrstvwxyz][a-z]*[aeiou][a-z]*$' > outputs/mixed.txt

echo "Pattern separation completed."
