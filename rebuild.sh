#!/bin/bash
set -e #quit script on error
mkdir -p /usr/src/app/public/quartz;
mkdir -p /usr/src/app/public/nginx;
cd /usr/src/app/;
npx quartz build --output ./public/quartz;
cp -r /usr/src/app/public/quartz/* /usr/src/app/public/nginx/;