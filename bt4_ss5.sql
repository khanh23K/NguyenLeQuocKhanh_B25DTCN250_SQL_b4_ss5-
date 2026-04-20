use ss5;
SELECT *
FROM Orders
WHERE reason = 'A' OR reason = 'B' OR reason = 'C' -- cách 1 
WHERE reason IN ('A', 'B', 'C'); -- cách 2
/*
Nếu Backend nhận một mảng rỗng [] và truyền trực tiếp vào SQL: IN (), bạn sẽ gặp lỗi Syntax Error vì mệnh đề IN bắt buộc phải có ít nhất một giá trị.

Cách chặn logic ở Backend:
Trước khi thực thi câu lệnh SQL, bạn cần kiểm tra độ dài của mảng (Array length):

Chặn sớm (Early Return): Nếu mảng rỗng, không gọi vào Database mà trả về kết quả rỗng luôn (vì chắc chắn không có dữ liệu nào khớp). Điều này giúp tiết kiệm tài nguyên hệ thống.

Giá trị mặc định (Fallback): Nếu vẫn bắt buộc phải chạy SQL, hãy gán cho nó một giá trị "không bao giờ tồn tại" (ví dụ: IN (NULL) hoặc IN ('-1')) để câu lệnh không lỗi nhưng cũng không trả về kết quả sai.

Logic If-Else: Chỉ nối (append) mệnh đề WHERE ... IN vào câu truy vấn nếu mảng có phần tử.
*/
