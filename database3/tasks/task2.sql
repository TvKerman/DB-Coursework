WITH booking_details AS (
    SELECT
        b.ID_customer,
        c.name,
        b.ID_room,
        r.ID_hotel,
        r.price,
        (b.check_out_date - b.check_in_date) AS nights,
        r.price * (b.check_out_date - b.check_in_date) AS booking_cost
    FROM Booking b
    JOIN Customer c ON b.ID_customer = c.ID_customer
    JOIN Room r ON b.ID_room = r.ID_room
),
customer_totals AS (
    SELECT
        ID_customer,
        name,
        COUNT(*) AS total_bookings,
        COUNT(DISTINCT ID_hotel) AS unique_hotels,
        SUM(booking_cost) AS total_spent
    FROM booking_details
    GROUP BY ID_customer, name
    HAVING COUNT(*) > 2 AND COUNT(DISTINCT ID_hotel) > 1
)
SELECT
    ID_customer,
    name,
    total_bookings,
    total_spent::NUMERIC(10,2) AS total_spent,
    unique_hotels
FROM customer_totals
WHERE total_spent > 500
ORDER BY total_spent ASC;

-- Столбец total_spent не совпадает с ожидаемым.
-- В схеме базы данных - price в таблице room это цена за ночь.
-- Следовательно чтобы получить общую стоимость нужно цену за ночь умножить на количество ночей.
-- Результат указанный в ожидаемом результате получается только если считать указанные в таблице цены, как цены за бронирование на весь срок.