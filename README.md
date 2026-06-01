# Supermarket Management System

## Giới thiệu chung

Ứng dụng quản lý siêu thị đa nền tảng viết bằng **Flutter**. Giao tiếp với Server qua **REST API** và lưu trữ đệm offline bằng **SQLite**.

---

## Phân quyền Người dùng (Roles)

- **Admin:** Quản lý tài khoản nhân viên và phân quyền.
- **Manager:** Quản lý sản phẩm, danh mục, nhà cung cấp, khuyến mãi, công nợ và xem báo cáo.
- **Cashier:** Mở/đóng ca, quét mã vạch bán hàng, tính tiền và tích điểm cho khách.

---

## Tính năng chính & File mã nguồn

Hệ thống được tổ chức theo kiến trúc sạch (**Clean Architecture**), phân tách rõ ràng:

1.  **Đăng nhập & Phân quyền:**
    - Đăng nhập & OTP: [login_page.dart] | [forgot_password_page.dart]
    - Định tuyến & Bảo vệ route: [main.dart]
2.  **Bán hàng & Quét mã (POS):**
    - Quét mã sản phẩm: [cashier_barcode_scanner_page.dart]
    - Quản lý ca làm việc: [cashier_open_shift_page.dart]
3.  **Quản lý Kho & Danh mục:**
    - Sản phẩm: [products_page.dart] | [add_product_page.dart]
    - Danh mục sản phẩm: [list_category_screen.dart]
4.  **Đối tác & Thành viên:**
    - Nhà cung cấp: [suppliers_page.dart]
    - Khách hàng: [customers_page.dart]
5.  **Khuyến mãi & Hạn sử dụng:**
    - Chiến dịch giảm giá: [discount.dart]
    - Theo dõi cận hạn: [expiration_page.dart]
6.  **Công nợ & Doanh thu:**
    - Quản lý công nợ: [creditors_page.dart]
    - Thống kê báo cáo: [revenue_report_page.dart]
7.  **Quản lý Nhân sự (Chỉ Admin):**
    - Quản lý tài khoản: [users_page.dart]

---

## Công nghệ sử dụng

- **Framework:** Flutter (phiên bản SDK Dart `^3.10.4` tại [pubspec.yaml]).
- **Routing:** `go_router` (Định tuyến khai báo & bảo vệ route).
- **API Network:** `http` (Giao tiếp RESTful API).
- **Local DB:** `sqflite` (Database SQLite offline cache).

---

## Hướng dẫn khởi chạy nhanh

1.  **Cài đặt thư viện:**
    ```bash
    flutter pub get
    ```
2.  **Chạy ứng dụng:**
    ```bash
    flutter run
    ```
