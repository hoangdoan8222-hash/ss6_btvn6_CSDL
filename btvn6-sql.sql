SELECT 
    u.user_name,
    h.star,
    SUM(b.total_price) AS total_spent
FROM users u
JOIN bookings b 
    ON u.user_id = b.user_id
JOIN hotels h 
    ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
  AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star DESC, total_spent DESC;