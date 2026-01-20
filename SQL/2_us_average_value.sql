SELECT region,
    year,
    AVG(value) AS US_average
FROM crop_enterprise_economics
WHERE region = 'U.S. total'
    AND year > 2015
GROUP BY region,
    year
ORDER BY year ASC