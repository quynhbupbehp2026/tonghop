@echo off
chcp 65001 >nul
title ĐANG CẬP NHẬT TESTPOINT VÀ ĐẨY LÊN VERCEL...
color 0B

echo =========================================================
echo    DỰ ÁN TỔNG HỢP - QUYNH BUP BE
echo    ĐANG QUÉT ẢNH MỚI TRONG THƯ MỤC TESTPOINT...
echo =========================================================
echo.

cd /d "Q:\TongHop"

:: Chạy script python quét danh sách ảnh tự động
python -c "import os, json; root = r'testpoint\images'; files = []; [files.append(os.path.relpath(os.path.join(dp, f), 'testpoint').replace('\\', '/')) for dp, dn, fn in os.walk(root) for f in fn if f.lower().endswith(('.jpg','.jpeg','.png','.webp','.bmp'))]; json.dump(files, open(r'testpoint\images_list.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=2); print('>> ĐÃ TÌM THẤY TỔNG CỘNG: ' + str(len(files)) + ' ẢNH TESTPOINT!')"

echo.
echo >> Đang đồng bộ lên Vercel (https://quynhbupbehp.vercel.app)...
echo.
call vercel --prod --yes

echo.
echo =========================================================
echo    HOÀN TẤT! DỮ LIỆU ĐÃ CẬP NHẬT THÀNH CÔNG LÊN WEB!
echo    Trang web: https://quynhbupbehp.vercel.app/testpoint/
echo =========================================================
echo.
timeout /t 5

