#!/bin/bash

DATE_NOW=$(date "+%d.%m.%Y")
TIME_NOW=$(date "+%H:%M")

get_country_name(){
    local public_ip=$(curl -s https://api.ipify.org)
    if [[ -z "$public_ip" ]]; then
        echo "Проблемы с интернетом"
    else
        curl -s https://ipinfo.io/$public_ip/country
    fi
}

echo "Настоящее время: $TIME_NOW"
echo "Сегодняшняя дата: $DATE_NOW"
echo -n "Вы в воздушном пространстве: "
get_country_name