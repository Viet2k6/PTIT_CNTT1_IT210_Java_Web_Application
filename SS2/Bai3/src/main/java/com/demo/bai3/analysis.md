1. 
Dùng Request: Vì lỗi chỉ cần hiện một lần ngay lúc đó.
Nếu dùng Session: Thông báo lỗi sẽ ở lại trên màn hình mãi, dù người dùng đã nhập đúng ở lần sau.
2. 
Dùng Application: Để lưu con số tổng chung cho toàn bộ nhân viên hệ thống.
Nếu dùng Session: Mỗi nhân viên sẽ có một bộ đếm riêng (người thấy số 5, người thấy số 1), không phản ánh đúng tổng lượt xem thực tế.
3.
Race Condition Là hiện tượng nhiều người cùng sửa đổi một dữ liệu tại một thời điểm dẫn đến sai lệch kết quả. 
Cách phòng tránh: Dùng synchronized để khóa tài nguyên khi đang xử lý