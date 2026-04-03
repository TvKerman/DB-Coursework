WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position)::NUMERIC(10,4) AS average_position,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
class_info AS (
    SELECT
        car_class,
        COUNT(*) AS cars_in_class
    FROM car_stats
    GROUP BY car_class
    HAVING COUNT(*) >= 2
),
class_avg AS (
    SELECT
        cs.car_class,
        AVG(cs.average_position)::NUMERIC(10,4) AS class_overall_avg
    FROM car_stats cs
    JOIN class_info ci ON cs.car_class = ci.car_class
    GROUP BY cs.car_class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
JOIN class_avg ca ON cs.car_class = ca.car_class
JOIN Classes cl ON cs.car_class = cl.class
WHERE cs.average_position < ca.class_overall_avg
ORDER BY cs.car_class, cs.average_position;