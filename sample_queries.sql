-- GMT 352 - Geographical Information Systems
-- Final Project - Paris Public Drinking Fountains
-- Sample SQL Queries
-- Sadık Teymur - 2210674032


-- QUERY 1
-- Number of fountains by arrondissement

SELECT
    arrondissement_name,
    COUNT(*) AS total_fountains
FROM public.fountain_availability_map
GROUP BY arrondissement_name
ORDER BY total_fountains DESC;


-- QUERY 2
-- Fountain availability by arrondissement

SELECT
    arrondissement_name,
    COUNT(*) AS total_fountains,
    COUNT(*) FILTER (
        WHERE availability_status = 'Available'
    ) AS available_fountains,
    COUNT(*) FILTER (
        WHERE availability_status = 'Unavailable'
    ) AS unavailable_fountains,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE availability_status = 'Available'
        ) / COUNT(*), 2
    ) AS availability_percentage
FROM public.fountain_availability_map
GROUP BY arrondissement_name
ORDER BY availability_percentage DESC;


-- QUERY 3
-- Unavailable fountains and their reasons

SELECT
    fountain_id,
    street_name,
    arrondissement_name,
    object_type,
    model,
    availability_status,
    unavailability_reason,
    observed_at
FROM public.fountain_availability_map
WHERE availability_status = 'Unavailable'
ORDER BY arrondissement_name, fountain_id;


-- QUERY 4
-- Five nearest available fountains to the Eiffel Tower

SELECT
    fountain_id,
    street_name,
    arrondissement_name,
    object_type,
    ROUND(
        ST_Distance(
            location::geography,
            ST_SetSRID(
                ST_MakePoint(2.2945, 48.8584),
                4326
            )::geography
        )::numeric, 2
    ) AS distance_m
FROM public.fountain_availability_map
WHERE availability_status = 'Available'
ORDER BY distance_m
LIMIT 5;


-- QUERY 5
-- Maintenance and inspection statistics by arrondissement

WITH maintenance_counts AS (
    SELECT
        fountain_id,
        COUNT(*) AS maintenance_count
    FROM public.maintenance_record
    GROUP BY fountain_id
),
inspection_counts AS (
    SELECT
        fountain_id,
        COUNT(*) AS inspection_count
    FROM public.inspection_record
    GROUP BY fountain_id
)
SELECT
    v.arrondissement_name,
    COUNT(DISTINCT v.fountain_id) AS total_fountains,
    SUM(COALESCE(m.maintenance_count, 0))
        AS total_maintenance_records,
    SUM(COALESCE(i.inspection_count, 0))
        AS total_inspection_records
FROM public.fountain_availability_map v
LEFT JOIN maintenance_counts m
    ON v.fountain_id = m.fountain_id
LEFT JOIN inspection_counts i
    ON v.fountain_id = i.fountain_id
GROUP BY v.arrondissement_name
ORDER BY v.arrondissement_name;