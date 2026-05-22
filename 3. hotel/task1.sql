SELECT
    c.name,
    c.email,
    c.phone,
    count(b.ID_booking) AS total_bookings,
    string_agg(distinct h.name, ', ' order by h.name) AS hotels_list,
    round(avg((b.check_out_date - b.check_in_date)), 2) AS avg_stay_days
FROM Booking b
         JOIN Customer c ON c.ID_customer = b.ID_customer
         JOIN Room r ON r.ID_room = b.ID_room
         JOIN Hotel h ON h.ID_hotel = r.ID_hotel
GROUP BY c.name, c.email, c.phone
HAVING
    count(*) > 2
   AND count(distinct h.ID_hotel) >= 2
ORDER BY total_bookings desc, c.name;