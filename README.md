# Bài 2: Trải Nghiệm Tồi Tệ Ở Lần Truy Cập Đầu Tiên

## 📋 Tóm Tắt Bài Toán

**Bối cảnh & Nghiệp vụ:**

- RikkeiMall lưu tên khách hàng vào Cookie `guest_name` sau lần mua hàng đầu tiên
- Lần truy cập tiếp theo: Hiển thị "Chào mừng [Tên] trở lại!"
- Khách mới tinh: Hiển thị "Chào khách lạ"

**Vấn đề hiện tại:**

- Khách hàng lần đầu vào trang chủ nhận lỗi **400 Bad Request**
- Thông báo lỗi: `MissingRequestCookieException: Missing cookie 'guest_name' for method parameter`
- Khách hàng tưởng web bị sập nên bỏ đi

---

## 🔍 PHẦN 1: PHÂN TÍCH LOGIC

### Tại Sao `if (guestName == null)` Vô Dụng?

#### ❌ Code Ban Đầu (Có Lỗi):

```java
@GetMapping("/home")
public String homePage(@CookieValue("guest_name") String guestName, Model model) {
    if (guestName == null) {  // ❌ Dòng này KHÔNG BAO GIỜ ĐƯỢC CHẠY!
        model.addAttribute("msg", "Chào khách lạ");
    } else {
        model.addAttribute("msg", "Chào mừng " + guestName + " trở lại!");
    }
    return "home-page";
}
```

#### 🚨 Giải Thích Chi Tiết:

1. **Mặc định của `@CookieValue`**:
   - Khi sử dụng `@CookieValue("guest_name")` mà không có cấu hình thêm
   - Spring Boot tự động đặt `required = true` (bắt buộc)
   - Điều này nghĩa là: **Cookie PHẢI tồn tại**

2. **Quá Trình Xử Lý Request (Timeline)**:

   ```
   1. Browser gửi request GET /home (KHÔNG có cookie "guest_name")
   ↓
   2. Spring DispatcherServlet nhận request
   ↓
   3. Spring tìm kiếm cookie "guest_name" → KHÔNG TÌM THẤY
   ↓
   4. Vì required = true, Spring ném MissingRequestCookieException
   ↓
   5. ⚠️ TRƯỚC KHI method homePage() được gọi
   ↓
   6. Method KHÔNG BAO GIỜ được thực thi
   ↓
   7. Exception được convert thành HTTP 400 Bad Request
   ↓
   8. Client nhận lỗi 400 → Trang trắng báo lỗi
   ```

3. **Kết Luận**:
   - Đoạn kiểm tra `if (guestName == null)` **KHÔNG BAO GIỜ ĐƯỢC CHẠY**
   - Vì exception đã được ném **BỎ TRƯỚC** khi method được gọi
   - Đây là lỗi thiết kế: Dựa vào exception handling thay vì logic lập trình bình thường

---

## ✅ PHẦN 2: GIẢI PHÁP

### Sửa Lỗi Bằng `required = false` + `defaultValue`

#### ✨ Code Đã Sửa:

```java
package com.re.bt2;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CookieValue;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.ui.Model;

@Controller
public class HomeController {

    @GetMapping("/home")
    public String homePage(
            @CookieValue(name = "guest_name", required = false, defaultValue = "Khách lạ") String guestName,
            Model model) {

        if (guestName == null || guestName.equals("Khách lạ")) {
            model.addAttribute("msg", "Chào khách lạ");
        } else {
            model.addAttribute("msg", "Chào mừng " + guestName + " trở lại!");
        }

        return "home-page";
    }
}
```

### Giải Thích Các Thay Đổi:

| Thuộc tính     | Giá trị        | Ý Nghĩa                                        |
| -------------- | -------------- | ---------------------------------------------- |
| `name`         | `"guest_name"` | Tên cookie cần tìm                             |
| `required`     | `false`        | ✅ **Tuyệt vời!** Cookie KHÔNG bắt buộc        |
| `defaultValue` | `"Khách lạ"`   | Nếu cookie không tồn tại, gán giá trị mặc định |

### Quá Trình Xử Lý Request (After Fix):

```
1. Browser gửi request GET /home (KHÔNG có cookie "guest_name")
↓
2. Spring DispatcherServlet nhận request
↓
3. Spring tìm kiếm cookie "guest_name" → KHÔNG TÌM THẤY
↓
4. Vì required = false, Spring KHÔNG ném exception
↓
5. Spring gán defaultValue "Khách lạ" cho biến guestName
↓
6. ✅ Method homePage() được gọi bình thường
↓
7. guestName = "Khách lạ" → Hiển thị "Chào khách lạ"
↓
8. Client nhận response thành công HTTP 200 OK
↓
9. 😊 Khách hàng thấy trang chủ với câu chào đúng
```

---

## 🎯 So Sánh Trước & Sau

### Scenario 1: Khách Truy Cập Lần Đầu (Không Có Cookie)

| Phần                | Trước Fix              | Sau Fix                     |
| ------------------- | ---------------------- | --------------------------- |
| **Kết quả**         | ❌ Lỗi 400 Bad Request | ✅ Hiển thị "Chào khách lạ" |
| **Trạng thái HTTP** | 400 (Bad Request)      | 200 (OK)                    |
| **Trải nghiệm**     | 😞 Trang trắng báo lỗi | 😊 Trang chủ bình thường    |

### Scenario 2: Khách Quay Lại (Có Cookie guest_name = "Nguyễn Văn A")

| Phần                | Trước Fix                            | Sau Fix                              |
| ------------------- | ------------------------------------ | ------------------------------------ |
| **Kết quả**         | ✅ "Chào mừng Nguyễn Văn A trở lại!" | ✅ "Chào mừng Nguyễn Văn A trở lại!" |
| **Trạng thái HTTP** | 200 (OK)                             | 200 (OK)                             |
| **Trải nghiệm**     | 😊 Bình thường                       | 😊 Bình thường                       |

---

## 💡 Bài Học Rút Ra

### ❌ **Sai Lầm Phổ Biến**:

1. Không cấu hình `required = false` khi cookie là tùy chọn
2. Dựa vào exception handling để xử lý logic bình thường
3. Không xem xét trải nghiệm người dùng lần đầu tiên

### ✅ **Best Practices**:

1. **Luôn xác định** cookie/parameter là bắt buộc hay không
2. **Sử dụng `required = false`** cho các tính năng tùy chọn
3. **Cung cấp `defaultValue`** để tránh null pointer exception
4. **Kiểm tra lỗi** từ phía client (browser), không phía server
5. **Đảm bảo lần truy cập đầu tiên** không gây lỗi

---

## 📝 Testing Guide

### Test Case 1: Khách Mới (Lần Đầu)

```
URL: http://localhost:8080/home
Cookies: (KHÔNG có)
Kết quả mong đợi: Hiển thị "Chào khách lạ"
HTTP Status: 200 OK
```

### Test Case 2: Khách Quay Lại (Có Cookie)

```
URL: http://localhost:8080/home
Cookies: guest_name=Nguyễn Văn A
Kết quả mong đợi: Hiển thị "Chào mừng Nguyễn Văn A trở lại!"
HTTP Status: 200 OK
```

---

## 📂 Cấu Trúc File

```
src/main/java/com/re/bt2/
├── HomeController.java      ← Controller mới (sửa lỗi)
└── HelloServlet.java        ← Servlet cũ (nếu còn dùng)

src/main/webapp/
└── home-page.jsp            ← View (hiển thị ${msg})
```

---

**Tác giả**: Copilot | **Ngày**: 06/05/2026
"# EX_SS09_Bt2" 
