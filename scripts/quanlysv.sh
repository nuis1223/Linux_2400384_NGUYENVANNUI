#!/bin/bash

DATA_FILE="data/sinhvien.txt"

if [ ! -f "$DATA_FILE" ]; then
    echo "Loi: Khong tim thay file du lieu $DATA_FILE!"
    exit 1
fi

while true; do
    echo ""
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"
    read -p "Nhap lua chon: " choice

    case $choice in
        1)
            echo "--- DANH SACH SINH VIEN ---"
            printf "%-10s | %-20s | %-5s\n" "Ma SV" "Ho Ten" "Diem"
            echo "------------------------------------------"
            awk -F',' '{printf "%-10s | %-20s | %-5s\n", $1, $2, $3}' "$DATA_FILE"
            ;;
        2)
            read -p "Nhap ma sinh vien can tim (VD: SV001): " masv
            result=$(awk -F',' -v id="$masv" 'tolower($1) == tolower(id) {print $0}' "$DATA_FILE")
            if [ -n "$result" ]; then
                echo "Tim thay sinh vien:"
                echo "$result" | awk -F',' '{printf "Ma SV: %s | Ho ten: %s | Diem: %s\n", $1, $2, $3}'
            else
                echo "Khong tim thay sinh vien co ma: $masv"
            fi
            ;;
        3)
            dat=$(awk -F',' '$3 >= 5 {count++} END {print count+0}' "$DATA_FILE")
            khong_dat=$(awk -F',' '$3 < 5 {count++} END {print count+0}' "$DATA_FILE")
            echo "--- THONG KE KET QUA ---"
            echo "So sinh vien dat (diem >= 5)      : $dat"
            echo "So sinh vien khong dat (diem < 5) : $khong_dat"
            ;;
        4)
            dtb=$(awk -F',' '{sum += $3; count++} END {if (count > 0) printf "%.2f", sum/count; else print 0}' "$DATA_FILE")
            echo "Diem trung binh cua ca lop la: $dtb"
            ;;
        5)
            echo "--- SINH VIEN CO DIEM CAO NHAT ---"
            max_score=$(awk -F',' 'BEGIN {max=0} {if ($3+0 > max) max=$3+0} END {print max}' "$DATA_FILE")
            awk -F',' -v max="$max_score" '$3+0 == max {printf "Ma SV: %s | Ho ten: %s | Diem: %s\n", $1, $2, $3}' "$DATA_FILE"
            ;;
        6)
            echo "--- DANH SACH SAP XEP THEO DIEM GIAM DAN ---"
            printf "%-10s | %-20s | %-5s\n" "Ma SV" "Ho Ten" "Diem"
            echo "------------------------------------------"
            sort -t',' -k3,3nr "$DATA_FILE" | awk -F',' '{printf "%-10s | %-20s | %-5s\n", $1, $2, $3}'
            ;;
        0)
            echo "Da thoat chuong trinh. Tam biet!"
            break
            ;;
        *)
            echo "Lua chon khong hop le! Vui long nhap tu 0 den 6."
            ;;
    esac
done
