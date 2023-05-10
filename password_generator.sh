#!/bin/bash

alphabet="abcdefghijklmnopqrstuvwxyz"
ALPHABET="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
special_characters="!@#$%^&*()_+=-"
digits="0123456789"

password=""

for ((i=1; i<=12; i++)); do
    r=$((RANDOM % 4))
    if [ $r -eq 0 ]; then
        password+="${alphabet:RANDOM % 26:1}"
    elif [ $r -eq 1 ]; then
        password+="${ALPHABET:RANDOM % 26:1}"
    elif [ $r -eq 2 ]; then
        password+="${special_characters:RANDOM % 14:1}"
    else
        password+="${digits:RANDOM % 10:1}"
    fi
done

passwords_dir="$(dirname "$0")/PASSWORDS"
mkdir -p "$passwords_dir"

read -p "Inserisci il nome del file: " file_name
file_path="$passwords_dir/$file_name.txt"
echo "$password" > "$file_path"

echo "Password generata e salvata nel file: $file_path"
