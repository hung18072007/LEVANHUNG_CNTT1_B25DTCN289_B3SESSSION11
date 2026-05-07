CREATE DATABASE B31;
USE B31;
DELIMITER //

CREATE PROCEDURE TinhPhiKhamBenh(
    IN sp_tong_chi_phi DECIMAL(15,2),
    IN sp_dien_benh_nhan VARCHAR(20),
    OUT sp_so_tien_thu DECIMAL(15,2),
    OUT sp_thong_bao VARCHAR(100)
)
BEGIN
    IF sp_tong_chi_phi < 0 THEN
        SET sp_so_tien_thu = 0;
        SET sp_thong_bao = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE sp_dien_benh_nhan
            WHEN 'BHYT' THEN 
                SET sp_so_tien_thu = sp_tong_chi_phi * 0.2;
            WHEN 'VIP' THEN 
                SET sp_so_tien_thu = sp_tong_chi_phi * 0.9;
            WHEN 'THUONG' THEN 
                SET sp_so_tien_thu = sp_tong_chi_phi;
            ELSE 
                SET sp_so_tien_thu = sp_tong_chi_phi; -- Mặc định nếu nhập sai diện
        END CASE;
        SET sp_thong_bao = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;
SET @tien_thu = 0;
SET @msg = '';
CALL TinhPhiKhamBenh(1000000, 'BHYT', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

CALL TinhPhiKhamBenh(1000000, 'VIP', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

CALL TinhPhiKhamBenh(1000000, 'THUONG', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

CALL TinhPhiKhamBenh(-500000, 'BHYT', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;