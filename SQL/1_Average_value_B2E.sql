SELECT region,
    AVG(value) AS avg_value,
    MIN(year) AS first_year,
    MAX(year) AS last_year
FROM crop_enterprise_economics
GROUP BY region;