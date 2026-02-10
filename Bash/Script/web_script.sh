#!/bin/bash

check_web_site_uptime(){
    statuscode=$(curl -s -I https://www.crummy.com/software/BeautifulSoup/bs4/doc/ | grep "HTTP" | awk '/^HTTP/ {print $2}')
    
    if [[ -z "$statuscode" ]]; then
        echo "Failed to get status code"
    elif [[ "$statuscode" == 200 || "$statuscode" == 301 ]]; then
        echo "Website is up (Status: $statuscode)"
    else 
        echo "Website has problem with status code: $statuscode"    
    fi
}

check_web_site_uptime