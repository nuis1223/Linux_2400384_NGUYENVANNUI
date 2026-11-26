#!/bin/bash

SOURCE_DIR="data"
BACKUP_DIR="backup"
LOG_FILE="logs/backup.log"

mkdir -p "$BACKUP_DIR" logs

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Loi: Thu muc '$SOURCE_DIR' khong ton tai!"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] | N/A | THAT BAI (Khong tim thay thu muc data)" >> "$LOG_FILE"
    exit 1
fi

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"

tar -czf "$BACKUP_PATH" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    echo "Sao luu thanh cong! File luu tai: $BACKUP_PATH"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] | $BACKUP_FILE | THANH CONG" >> "$LOG_FILE"
    echo "--- Danh sach cac file da sao luu ---"
    ls -lh "$BACKUP_DIR"
else
    echo "Sao luu that bai!"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] | $BACKUP_FILE | THAT BAI" >> "$LOG_FILE"
    exit 1
fi
echo "Ket thuc tien trinh sao luu."
