WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position)::NUMERIC(10,4) AS average_position,
        COUNT(r.race) AS race_count,
        cl.country AS car_country
    FROM Cars c
    JOIN Results r ON c.name = r.car
    JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, c.class, cl.country
),
class_low_count AS (
    SELECT
        car_class,
        COUNT(*) AS low_position_count
    FROM car_stats
    WHERE average_position > 3.0
    GROUP BY car_class
),
max_low_count AS (
    SELECT MAX(low_position_count) AS max_count FROM class_low_count
),
best_classes AS (
    SELECT car_class
    FROM class_low_count
    CROSS JOIN max_low_count mlc
    WHERE low_position_count = mlc.max_count
),
class_total_races AS (
    SELECT
        c.class,
        COUNT(DISTINCT r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    WHERE c.class IN (SELECT car_class FROM best_classes)
    GROUP BY c.class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cs.car_country,
    ctr.total_races,
    clc.low_position_count
FROM car_stats cs
JOIN best_classes bc ON cs.car_class = bc.car_class
JOIN class_low_count clc ON cs.car_class = clc.car_class
JOIN class_total_races ctr ON cs.car_class = ctr.class
WHERE cs.average_position > 3.0
ORDER BY clc.low_position_count DESC;

-- Вывод запроса отличается от ожидаемого.
-- В ожидаемом учитывается лишний Sedan в low_position_count
