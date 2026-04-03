WITH class_avg AS (
    SELECT
        c.class,
        AVG(r.position)::NUMERIC(10,4) AS class_avg_position
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
),
min_class_avg AS (
    SELECT MIN(class_avg_position) AS min_avg FROM class_avg
),
best_classes AS (
    SELECT class
    FROM class_avg
    CROSS JOIN min_class_avg mca
    WHERE class_avg_position = mca.min_avg
),
car_stats AS (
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
class_total_races AS (
    SELECT
        c.class,
        COUNT(DISTINCT r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    WHERE c.class IN (SELECT class FROM best_classes)
    GROUP BY c.class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cs.car_country,
    ctr.total_races
FROM car_stats cs
JOIN best_classes bc ON cs.car_class = bc.class
JOIN class_total_races ctr ON cs.car_class = ctr.class
ORDER BY cs.average_position;