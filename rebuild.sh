#!/bin/bash
set -e #quit script on error
mkdir -p /usr/src/app/public/quartz;
mkdir -p /usr/src/app/public/nginx;
cd /usr/src/app/;

# Zeitstempel in index.md aktualisieren
STAMP=$(TZ='Europe/Berlin' date '+%d.%m.%Y %H:%M Uhr')
sed -i "s/^Zuletzt aktualisiert:.*/Zuletzt aktualisiert: $STAMP/" content/index.md

#Quartz bauen
npx quartz build --output ./public/quartz;

#Inhalt nach Nginx kopieren
cp -r /usr/src/app/public/quartz/* /usr/src/app/public/nginx/;