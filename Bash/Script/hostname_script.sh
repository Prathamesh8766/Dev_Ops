#!/bin/bash

host_name(){
    if [ -z "$1" ]; then
        echo "Provide the file"
    else
        
        echo "Host name is $(hostname)" >> $1
    fi    
}

host_name "$1"