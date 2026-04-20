SELECT 
    user_name AS Ten_Khách_Hàng,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc'
        
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;


--  dùng CASE WHEN để rẽ nhánh logic và từ khóa as để tạo cột ảo xếp hạng trực tiếp khi SELECT.

-- Đặt WHEN total_orders IS NULL lên dòng đầu tiên để chặn đầu và gán nhãn Bạc, tránh việc dữ liệu trống bị lọt lưới khi so sánh số học