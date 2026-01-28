#!/bin/bash
directory_parent="/home/prathamesh/DevOps/Bash/Script"
directory_to_backup="DirectoryToBackup"

current_date=$(date +%Y-%m-%d-%H)
backup_location="/home/prathamesh/DevOps/Bash/Script"
tar -czf "$backup_location/backup-$current_date.tar.gz" \
    -C "$directory_parent" \
    "$directory_to_backup"
echo  "Backup of $directory_to_backup to $backup_location on $current_date"
echo "end"
