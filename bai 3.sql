create database bai3 ;
use bai3 ;
-- xac dinh dau vao                     
-- p_TongChiPhi  DECIMAL     Tổng chi phí điều trị      
-- p_DienBenhNhan VARCHAR      Diện bệnh nhân (`BHYT`, `VIP`, `THUONG`)
-- xac dinh dau ra                       
-- p_SoTienPhaiThu OUT DECIMAL   Số tiền cuối cùng bệnh nhân phải trả 
 -- p_ThongBao      OUT VARCHAR   Thông báo trạng thái                 
-- IN  để nhận dữ liệu đầu vào
-- OUT để trả kết quả tính toán và thông báo
-- giải pháp 
-- 1 
-- nân vào tong chi hi va dien benh nhan
-- b2 kiẻm tra xem có lớn hơn 0 k 
-- b3 nếu hợp lệ thì xét diện bênh mnhan 

DELIMITER //
CREATE PROCEDURE TinhVienPhi(
    IN p_TongChiPhi DECIMAL(15,2),
    IN p_DienBenhNhan VARCHAR(20),

    OUT p_SoTienPhaiThu DECIMAL(15,2),
    OUT p_ThongBao VARCHAR(255)
)
BEGIN
    -- Kiểm tra dữ liệu âm
    IF p_TongChiPhi < 0 THEN
        SET p_SoTienPhaiThu = 0;
        SET p_ThongBao = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE
            WHEN p_DienBenhNhan = 'BHYT' THEN
                SET p_SoTienPhaiThu = p_TongChiPhi * 0.2;
            WHEN p_DienBenhNhan = 'VIP' THEN
                SET p_SoTienPhaiThu = p_TongChiPhi * 0.9;
            WHEN p_DienBenhNhan = 'THUONG' THEN
                SET p_SoTienPhaiThu = p_TongChiPhi;
            ELSE
                SET p_SoTienPhaiThu = p_TongChiPhi;
        END CASE;
        SET p_ThongBao = 'Đã tính toán xong';
    END IF;
END//
DELIMITER ;