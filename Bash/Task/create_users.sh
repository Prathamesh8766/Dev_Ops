#!/bin/bash

InputFile="user_list.txt"
OutputFile="credentials.txt"

if [ ! -f "$InputFile" ]; then
    echo "User list file does not exist"
    exit 1
fi

while read -r username; do
    [[ -z "$username" ]] && continue # -z tells "Is the string empty"

    if id "$username" &> /dev/null; then 
        echo "User $username already exists."
        continue
    fi

    useradd -m "$username"

    password=$(openssl rand -base64 10)
    echo "$username:$password" | chpasswd

    echo "$username : $password" >> "$OutputFile"

    echo "User created: $username"

done < "$InputFile"

echo "All users created. Saved in $OutputFile"

