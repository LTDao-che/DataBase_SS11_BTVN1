
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Chỉ cập nhật nếu ID khớp VÀ trạng thái hiện tại là 'Pending'
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id 
      AND status = 'Pending';
END //

DELIMITER ;