USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15)
)
BEGIN
    -- Không nhập dữ liệu
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SELECT 
            0 AS total_due,
            'Vui long nhap ID hoac so dien thoai' AS message;
    -- Tìm theo ID
    ELSEIF p_patient_id IS NOT NULL THEN
        SELECT 
            IFNULL(pi.total_due, 0) AS total_due,
            IF(pi.total_due IS NULL,
               'Khong tim thay benh nhan',
               'Tra cuu thanh cong') AS message
        FROM Patients p
        LEFT JOIN Patient_Invoices pi
        ON p.patient_id = pi.patient_id
        WHERE p.patient_id = p_patient_id;
    -- Tìm theo Phone
    ELSE
        SELECT 
            IFNULL(pi.total_due, 0) AS total_due,
            IF(pi.total_due IS NULL,
               'Khong tim thay benh nhan',
               'Tra cuu thanh cong') AS message
        FROM Patients p
        LEFT JOIN Patient_Invoices pi
        ON p.patient_id = pi.patient_id
        WHERE p.phone = p_phone;
    END IF;
END //
DELIMITER ;

-- Cách 1: IF...ELSE
-- NULL cả 2 -> báo lỗi
-- Có ID -> tìm theo ID
-- Không có ID -> tìm theo Phone
-- Ưu: rõ ràng, dễ kiểm soát, tối ưu
-- Nhược: code dài hơn

-- Cách 2: WHERE linh hoạt
-- Dùng 1 câu SELECT với WHERE patient_id = ID OR phone = Phone
-- Ưu: ngắn gọn, dễ viết
-- Nhược: khó xử lý NULL, kém tối ưu hơn

-- Vì thế nên ưu tiên cách 1