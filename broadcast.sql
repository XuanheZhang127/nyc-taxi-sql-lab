SELECT /*+ BROADCAST(d) */ f.borough, d.zone_count, COUNT(*) AS trips,
       SUM(f.fare_cents) AS fare_cents, SUM(f.duration_sec) AS duration_seconds
FROM facts f
JOIN districts d ON f.borough = d.borough
GROUP BY f.borough, d.zone_count
ORDER BY f.borough
