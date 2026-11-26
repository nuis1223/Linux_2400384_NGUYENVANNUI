#!/bin/bash

mkdir -p logs

{
    echo "=========================================="
    echo "       THONG TIN KIEM TRA HE THONG        "
    echo "=========================================="
    echo "Nguoi dung hien tai : $(whoami)"
    echo "Ten may tinh        : $(hostname)"
    echo "Ngay gio hien tai   : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Phien ban Kernel    : $(uname -r)"
    echo ""
    echo "--- Dung luong RAM ---"
    free -h
    echo ""
    echo "--- Dung luong O dia ---"
    df -h /
    echo ""
    echo "--- Kiem tra ket noi mang ---"
    if ping -c 2 -W 3 google.com.vn > /dev/null 2>&1; then
        echo "Trang thai mang     : Co ket noi mang"
    else
        echo "Trang thai mang     : Khong xac nhan duoc ket noi mang"
    fi
    echo "=========================================="
} | tee logs/hethong.log
