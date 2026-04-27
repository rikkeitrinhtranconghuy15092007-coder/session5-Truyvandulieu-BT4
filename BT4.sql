SELECT * 
FROM Orders 
WHERE cancel_reason = 'KHACH_HUY' 
   OR cancel_reason = 'QUAN_DONG_CUA' 
   OR cancel_reason = 'KHONG_CO_TAI_XE' 
   OR cancel_reason = 'BOM_HANG';
   
   SELECT * 
FROM Orders 
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

function getFailedOrders(reasons) {
    if (!reasons || reasons.length === 0) {
        return []; // Trả về mảng rỗng luôn, không truy vấn DB
    }
    // Nếu có data, mới thực hiện gọi SQL với biến reasons
    return db.query("SELECT * FROM Orders WHERE cancel_reason IN (?)", [reasons]);
}

SELECT 
    order_id, 
    customer_name, 
    order_status, 
    cancel_reason, 
    created_at
FROM Orders
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC;