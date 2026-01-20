WITH US_average AS (
    SELECT AVG(value) as US_average
    FROM crop_enterprise_economics
    WHERE region = 'U.S. total'
)
SELECT region,
    AVG(value) as avg_region_value,
    US_average,
    AVG(value) - US_average as premium_dis
FROM crop_enterprise_economics
    CROSS JOIN US_average
WHERE region <> 'U.S. total'
GROUP BY region,
    US_average
    /*
     This query calculates a long-term national benchmark and then compares 
     each individual region against it. First, it computes the average value 
     across all years for the U.S. total, which serves as a baseline. Then, for
     every region except the U.S. total, it calculates that region’s average 
     value over time and places it side-by-side with the U.S. average. 
     The final column shows the difference between the regional average and the 
     national average, indicating whether each region historically performs at 
     a premium (above the U.S. average) or a discount (below the U.S. average).
     */
    /*
     [
     {
     "region": "Prairie Gateway",
     "avg_region_value": 59.82175308641971,
     "us_average": 65.98433333333335,
     "premium_dis": -6.162580246913642
     },
     {
     "region": "Southern Seaboard",
     "avg_region_value": 37.72477777777776,
     "us_average": 65.98433333333335,
     "premium_dis": -28.259555555555593
     },
     {
     "region": "Heartland",
     "avg_region_value": 75.34476368159208,
     "us_average": 65.98433333333335,
     "premium_dis": 9.360430348258731
     },
     {
     "region": "Fruitful Rim",
     "avg_region_value": 96.39444444444446,
     "us_average": 65.98433333333335,
     "premium_dis": 30.410111111111107
     },
     {
     "region": "Basin and Range",
     "avg_region_value": 90.64933333333336,
     "us_average": 65.98433333333335,
     "premium_dis": 24.665000000000006
     },
     {
     "region": "Northern Great Plains",
     "avg_region_value": 73.97502487562188,
     "us_average": 65.98433333333335,
     "premium_dis": 7.9906915422885305
     },
     {
     "region": "Mississippi Portal",
     "avg_region_value": 46.27833333333332,
     "us_average": 65.98433333333335,
     "premium_dis": -19.70600000000003
     },
     {
     "region": "Northern Crescent",
     "avg_region_value": 82.8857987421383,
     "us_average": 65.98433333333335,
     "premium_dis": 16.901465408804953
     }
     ]
     */