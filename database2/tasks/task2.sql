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
min_avg AS (
    SELECT MIN(average_position) AS min_position FROM car_stats
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
CROSS JOIN min_avg ma
JOIN Classes cl ON cs.car_class = cl.class
WHERE cs.average_position = ma.min_position
ORDER BY cs.car_name
LIMIT 1;