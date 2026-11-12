# HƯỚNG DẪN CẤU HÌNH FIREBASE CHO TRANG TỔNG HỢP (KIM CHI MOBILE)

Trang web đã được tích hợp sẵn 2 chế độ:
1. **Khách hàng truy cập:** Chỉ xem các liên kết, bấm mở link hoặc sao chép, không bao giờ thấy nút Sửa hay Xóa.
2. **Quản trị viên (Admin):** Bấm nút `Đăng nhập` ở góc trên cùng bên phải để đăng nhập. Sau khi đăng nhập, xuất hiện nút **Thêm liên kết mới**, nút **Sửa (bút chì)**, **Xóa (thùng rác)** trên từng thẻ.

---

### BƯỚC 1: Bật Firebase Authentication (Đăng nhập Email/Mật khẩu)
1. Vào [Firebase Console](https://console.firebase.google.com/) -> Chọn Project của bạn.
2. Bên menu trái, chọn **Build** -> **Authentication**.
3. Bấm tab **Sign-in method** -> Chọn **Email/Password** -> Bật **Enable** -> Bấm **Save**.
4. Vào tab **Users** -> Bấm **Add user** -> Nhập Email và Mật khẩu tài khoản Admin của bạn.

---

### BƯỚC 2: Bật Cloud Firestore (Cơ sở dữ liệu lưu các thẻ)
1. Bên menu trái, chọn **Build** -> **Firestore Database**.
2. Nếu chưa tạo, bấm **Create database** -> Chọn chế độ **Start in production mode** -> Chọn vị trí (ví dụ `asia-southeast1` hoặc mặc định) -> Hoàn tất.
3. Vào tab **Rules** (Quy tắc bảo mật), dán đoạn mã sau để **Khách chỉ được đọc, chỉ Admin mới được ghi**:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /portal/links_data {
      // Cho phép mọi người đọc dữ liệu
      allow read: if true;
      // Chỉ tài khoản đã đăng nhập mới được thêm/sửa/xóa
      allow write: if request.auth != null;
    }
  }
}
```
4. Bấm **Publish** để lưu Rules.

---

### BƯỚC 3: Điền Firebase Config vào dự án
1. Vào **Project Settings** (biểu tượng bánh răng góc trên bên trái) -> Mục **General** kéo xuống phần **Your apps**.
2. Chọn ứng dụng Web `</>` -> Copy các thông số và dán vào file [firebase-config.js](file:///q:/TongHop/firebase-config.js).

---

> [!TIP]
> **Chế độ chạy thử không cần Firebase:**
> Trong lúc chưa điền Firebase Config, trang vẫn hoạt động bình thường với 8 thẻ mẫu. Khi bấm **Đăng nhập**, bạn có thể nhập mật khẩu test là `admin123` để trải nghiệm thử giao diện thêm/sửa/xóa ngay trên máy!

