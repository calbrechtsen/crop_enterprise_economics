WITH national AS (
    SELECT year,
        AVG(value) AS us_avg
    FROM crop_enterprise_economics
    WHERE region = 'U.S. total'
    GROUP BY year
),
joined AS (
    SELECT c.region,
        c.year,
        c.value,
        n.us_avg
    FROM crop_enterprise_economics c
        JOIN national n USING (year)
    WHERE c.region <> 'U.S. total'
)
SELECT region,
    AVG(value) FILTER (
        WHERE us_avg > (
                SELECT AVG(us_avg)
                FROM national
            )
    ) AS good_year_avg,
    AVG(value) FILTER (
        WHERE us_avg <= (
                SELECT AVG(us_avg)
                FROM national
            )
    ) AS bad_year_avg
FROM joined
GROUP BY region;
/*
 This query works by enriching regional observations with contemporaneous 
 national context, enabling conditional aggregation based on macro-level 
 performance. Specifically, the joined CTE performs a temporal join between 
 regional data and the U.S. national average on the year dimension, so that 
 each region–year observation carries both its local value and the corresponding 
 national benchmark (us_avg). This denormalized structure allows the final 
 query to apply FILTERed aggregates, computing region-level averages conditioned 
 on whether national performance in that year is above or below the long-run 
 national mean. In effect, the analysis separates systematic (national) variation
 from cross-sectional (regional) variation, making it possible to compare how 
 regions behave during nationally strong versus weak periods using a single 
 grouped aggregation.
 */
/*
 [
 {
 "region": "Northern Great Plains",
 "good_year_avg": 86.84603174603177,
 "bad_year_avg": 52.351733333333314
 },
 {
 "region": "Northern Crescent",
 "good_year_avg": 99.65101010101009,
 "bad_year_avg": 55.22320000000002
 },
 {
 "region": "Basin and Range",
 "good_year_avg": 102.53388235294119,
 "bad_year_avg": 70.4456
 },
 {
 "region": "Fruitful Rim",
 "good_year_avg": 111.7539411764706,
 "bad_year_avg": 70.28330000000001
 },
 {
 "region": "Prairie Gateway",
 "good_year_avg": 69.71201960784312,
 "bad_year_avg": 43.00829999999999
 },
 {
 "region": "Heartland",
 "good_year_avg": 90.80503968253971,
 "bad_year_avg": 49.37149999999999
 },
 {
 "region": "Mississippi Portal",
 "good_year_avg": null,
 "bad_year_avg": 46.27833333333332
 },
 {
 "region": "Southern Seaboard",
 "good_year_avg": null,
 "bad_year_avg": 37.72477777777776
 }
 ]
 */