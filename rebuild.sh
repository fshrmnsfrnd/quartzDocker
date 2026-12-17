#!/bin/bash
mkdir -p /usr/src/app/public/quartz;
mkdir -p /usr/src/app/public/nginx;
cd /usr/src/app/;
npx quartz build --output ./public/quartz && build_status="success" || build_status="failed";

if [build_status="success"]; then
    cp -r /usr/src/app/public/quartz/* /usr/src/app/public/nginx/;
fi