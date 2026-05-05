-- input / output
/*
input:
Bảng: Drivers
Tham số từ hệ thống:
min_trust_score

output:
Danh sách tài xế gồm:
driver_id
driver_name
status
trust_score
distance_km
*/

-- Logic Backend
/*
- Nhận min_trust_score từ config
- IF min_trust_score < 0
    → set lại = 0 (hoặc báo lỗi)
    → không cho chạy SQL với giá trị âm
- ELSE
    → dùng giá trị bình thường
    
nếu để trust_score >= -10
thì tất cả tài xế đều pass, sai logic
*/

-- câu lệnh SQL
SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;
