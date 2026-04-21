 -- Tổng số đơn (tất cả trạng thái)
--  Dùng:
-- COUNT(*)
--  Số đơn bị hủy
-- Không thể dùng COUNT(*) trực tiếp
--  phải “đếm có điều kiện”:

-- Chỉ đếm khi status = 'CANCELLED'

SELECT user_id,
       COUNT(*) AS total_bookings,
       COUNT(CASE WHEN status = 'CANCELLED' THEN status END) AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING total_bookings >= 10
   AND cancelled_bookings > 5;