1. XSS Là lỗ hổng cho phép kẻ tấn công chèn các đoạn mã script vào trang web. Khi người dùng khác xem trang đó, trình duyệt sẽ thực thi đoạn mã này.

2. c:if>: Chỉ dùng cho 1 điều kiện đơn . <c:choose>: Dùng cho cấu trúc rẽ nhánh nhiều tầng. Trong bài này, phần "Giá vé" và "Vé còn lại" nên dùng <c:choose> vì chúng ta có 3 trạng thái (Hết vé, Sắp hết, Còn nhiều) cần xử lý riêng biệt.

3. Vấn đề Context Path: Nếu hardcode href="/events/1", khi deploy lên server với tên app là /ticketing, link sẽ bị sai
Giải pháp: <c:url> tự động lấy context path hiện tại và gắn vào đầu URL, đảm bảo link luôn đúng dù bạn deploy ở bất cứ đâ