#!/bin/bash
LOG_DIR="/home/fangtang268/user-admin-platform/logs"
NGINX_LOG_DIR="/var/log/nginx"
DATE=$(date +%Y%m%d)
if [ -f ${LOG_DIR}/app.log ]; then
    mv ${LOG_DIR}/app.log ${LOG_DIR}/app-${DATE}.log
    mv ${LOG_DIR}/error.log ${LOG_DIR}/error-${DATE}.log
fi
if [ -f ${NGINX_LOG_DIR}/user-admin-access.log ]; then
    mv ${NGINX_LOG_DIR}/user-admin-access.log ${NGINX_LOG_DIR}/user-admin-access-${DATE}.log
    mv ${NGINX_LOG_DIR}/user-admin-error.log ${NGINX_LOG_DIR}/user-admin-error-${DATE}.log
fi
echo "196745ft" | sudo -S systemctl restart user-admin.service
echo "196745ft" | sudo -S systemctl reload nginx
find ${LOG_DIR} -name "app-*.log" -mtime +7 -delete
find ${LOG_DIR} -name "error-*.log" -mtime +7 -delete
find ${NGINX_LOG_DIR} -name "user-admin-access-*.log" -mtime +7 -delete
find ${NGINX_LOG_DIR} -name "user-admin-error-*.log" -mtime +7 -delete
echo "日志切割完成：${DATE}"
