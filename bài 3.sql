use session_05;
-- input  đầu vào
-- điểm tối thiểu của tài xế(min_trust_score)
-- số tài xế cần lấy 
-- Output đầu ra 
-- danh sách tài xế đã lọc và sắp xếp

-- logic
-- Nếu min_trust_score NULL → gán mặc định 80
-- Nếu min_trust_score < 0 → set lại = 0 (hoặc = 80 theo rule business)
-- Nếu min_trust_score > 100 → set lại = 100 (giới hạn hợp lệ)

SELECT 
    driver_id, 
    driver_name, 
    status, 
    trust_score, 
    distance_km
FROM Drivers
WHERE 
    status = 'AVAILABLE' 
    AND trust_score >= 80
ORDER BY distance_km ASC,trust_score DESC;  