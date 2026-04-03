WITH booking_info AS (
    SELECT
        b.ID_customer,
        c.name,
        c.email,
        c.phone,
        b.ID_room,
        r.ID_hotel,
        h.name AS hotel_name,
        (b.check_out_date - b.check_in_date) AS stay_duration
    FROM Booking b
    JOIN Customer c ON b.ID_customer = c.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
    JOIN Hotel h ON r.ID_hotel = h.ID_hotel
),
customer_stats AS (
    SELECT
        ID_customer,
        name,
        email,
        phone,
        COUNT(*) AS total_bookings,
        COUNT(DISTINCT ID_hotel) AS unique_hotels,
        AVG(stay_duration)::NUMERIC(10,4) AS avg_stay_duration,
        STRING_AGG(DISTINCT hotel_name, ', ' ORDER BY hotel_name) AS hotel_list
    FROM booking_info
    GROUP BY ID_customer, name, email, phone
    HAVING COUNT(*) > 2 AND COUNT(DISTINCT ID_hotel) > 1
)
SELECT
    name,
    email,
    phone,
    total_bookings,
    hotel_list,
    avg_stay_duration
FROM customer_stats
ORDER BY total_bookings DESC;