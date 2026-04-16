# NEWS APP - Flutter Midterm Project

## Thông tin sinh viên
- **Họ và tên:** Hoàng Văn Nam
- **Mã sinh viên:** 20220931
- **Môn học:** ĐỀ THI THỰC HÀNH GIỮA KỲ: CHUYÊN ĐỀ TỐT NGHIỆP 2 (FLUTTER)
- **Chủ đề:** XÂY DỰNG ỨNG DỤNG QUẢN LÝ TIN TỨC CÁ NHÂN (NEWS APP)

## Chức năng đã có
- Trang giới thiệu đầu tiên với đầy đủ thông tin sinh viên, môn học, lớp học và nút đi vào project.
- Màn hình danh sách tin tức lấy dữ liệu từ `https://jsonplaceholder.typicode.com/posts`.
- Mỗi bài viết có hình minh họa, tiêu đề, mô tả ngắn và ngày đăng.
- Tìm kiếm bài báo theo tiêu đề ngay tại màn hình chính.
- Pull-to-refresh để tải lại danh sách bài viết.
- Màn hình chi tiết bài viết.
- Nút thêm/xóa yêu thích ngay tại màn hình chi tiết và trên danh sách.
- Màn hình danh sách yêu thích sử dụng `Provider` để quản lý trạng thái.
- Hiển thị loading khi tải dữ liệu.
- Hiển thị lỗi bằng `SnackBar` và widget lỗi khi API/network có vấn đề.
- Kiến trúc cơ bản theo hướng `Model - View - ViewModel - Service`.

## Cấu trúc thư mục chính
```text
lib/
  core/
  models/
  services/
  viewmodels/
  screens/
  widgets/
```

## Cách nhanh nhất để tạo project chạy được
### Windows
- Giải nén file zip.
- Chạy file `SETUP_WINDOWS.bat`.
- Script sẽ tự động:
  - tạo project Flutter gốc
  - chép source code News App vào
  - chạy `flutter pub get`
- Sau đó mở thư mục `news_app_midterm_ready` bằng VS Code và chạy `flutter run`.

### macOS / Linux
- Mở terminal tại thư mục project rồi chạy:
```bash
chmod +x SETUP_MAC_LINUX.sh
./SETUP_MAC_LINUX.sh
```
- Sau đó mở thư mục `news_app_midterm_ready` bằng VS Code và chạy `flutter run`.

## Cách chạy project trên VS Code
### 1. Cài môi trường
- Cài **Flutter SDK**
- Cài **VS Code**
- Cài extension **Flutter** và **Dart** trong VS Code

### 2. Kiểm tra môi trường
Mở terminal và chạy:
```bash
flutter doctor
```
Nếu còn lỗi môi trường thì sửa hết trước khi chạy project.

### 3. Mở project
- Giải nén thư mục project.
- Khuyến nghị chạy `SETUP_WINDOWS.bat` hoặc `SETUP_MAC_LINUX.sh` trước, sau đó mở thư mục `news_app_midterm_ready` bằng VS Code.

### 4. Cài package
Trong terminal của VS Code chạy:
```bash
flutter pub get
```

### 5. Chạy ứng dụng
Cắm điện thoại / mở emulator rồi chạy:
```bash
flutter run
```

## Lưu ý
- App dùng API mẫu nên không cần backend riêng.
- Nếu API bị chặn mạng hoặc mất kết nối, app sẽ hiện thông báo lỗi và nút tải lại.
- Hình ảnh minh họa được tạo từ dịch vụ ảnh ngẫu nhiên qua URL động.

## Gợi ý chấm điểm
- **Home Screen:** Có danh sách, ảnh, tiêu đề, mô tả, ngày đăng, refresh.
- **Detail Screen:** Có nội dung chi tiết, back, favorite.
- **Favorite & Search:** Có Provider quản lý yêu thích và tìm kiếm.
- **UX/Lỗi:** Có loading, SnackBar, widget lỗi.
