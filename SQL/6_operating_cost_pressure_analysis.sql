WITH regional_costs AS (
    SELECT region,
        year,
        SUM(value) AS total_cost
    FROM crop_enterprise_economics
    WHERE category = 'Operating costs'
    GROUP BY region,
        year
)
SELECT region,
    year,
    total_cost,
    ROUND(
        (
            (
                total_cost - LAG(total_cost) OVER (
                    PARTITION BY region
                    ORDER BY year
                )
            ) / NULLIF(
                LAG(total_cost) OVER (
                    PARTITION BY region
                    ORDER BY year
                ),
                0
            ) * 100
        )::numeric,
        2
    ) AS pct_change_from_prev_year
FROM regional_costs
ORDER BY region,
    year;
/*
 This query performs a year-over-year analysis of regional operating 
 cost trends by aggregating total operating costs at the region–year 
 level and applying window functions to calculate temporal deltas. 
 A common table expression (CTE) is used to pre-aggregate operating costs 
 by region and year, which improves readability and prevents repeated 
 aggregation. The LAG() window function, partitioned by region and ordered 
 by year, is then applied to retrieve the prior year’s total cost for 
 each region. Percentage change is computed by normalizing the difference 
 between current and prior-year costs against the lagged value. To ensure 
 numerical stability and prevent division-by-zero errors, the denominator 
 is wrapped in NULLIF(), and the final expression is explicitly cast to NUMERIC 
 to support precision-safe rounding using PostgreSQL’s ROUND() function. 
 This approach enables a robust measurement of regional cost pressure over 
 time while handling common data irregularities in survey-based economic datasets.
 */
/*
 [
 {
 "region": "Basin and Range",
 "year": "1998",
 "total_cost": 168.15999999999997,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Basin and Range",
 "year": "1999",
 "total_cost": 157.78,
 "pct_change_from_prev_year": "-6.17"
 },
 {
 "region": "Basin and Range",
 "year": "2000",
 "total_cost": 165.88,
 "pct_change_from_prev_year": "5.13"
 },
 {
 "region": "Basin and Range",
 "year": "2001",
 "total_cost": 182.04000000000002,
 "pct_change_from_prev_year": "9.74"
 },
 {
 "region": "Basin and Range",
 "year": "2002",
 "total_cost": 165.68,
 "pct_change_from_prev_year": "-8.99"
 },
 {
 "region": "Basin and Range",
 "year": "2003",
 "total_cost": 190.86,
 "pct_change_from_prev_year": "15.20"
 },
 {
 "region": "Basin and Range",
 "year": "2004",
 "total_cost": 171.52,
 "pct_change_from_prev_year": "-10.13"
 },
 {
 "region": "Basin and Range",
 "year": "2005",
 "total_cost": 192.72,
 "pct_change_from_prev_year": "12.36"
 },
 {
 "region": "Basin and Range",
 "year": "2006",
 "total_cost": 204.52,
 "pct_change_from_prev_year": "6.12"
 },
 {
 "region": "Basin and Range",
 "year": "2007",
 "total_cost": 225.42,
 "pct_change_from_prev_year": "10.22"
 },
 {
 "region": "Basin and Range",
 "year": "2008",
 "total_cost": 304.28,
 "pct_change_from_prev_year": "34.98"
 },
 {
 "region": "Basin and Range",
 "year": "2009",
 "total_cost": 268.17999999999995,
 "pct_change_from_prev_year": "-11.86"
 },
 {
 "region": "Basin and Range",
 "year": "2010",
 "total_cost": 244.7,
 "pct_change_from_prev_year": "-8.76"
 },
 {
 "region": "Basin and Range",
 "year": "2011",
 "total_cost": 284.72,
 "pct_change_from_prev_year": "16.35"
 },
 {
 "region": "Basin and Range",
 "year": "2012",
 "total_cost": 300.55999999999995,
 "pct_change_from_prev_year": "5.56"
 },
 {
 "region": "Basin and Range",
 "year": "2013",
 "total_cost": 302.6,
 "pct_change_from_prev_year": "0.68"
 },
 {
 "region": "Basin and Range",
 "year": "2014",
 "total_cost": 299.88,
 "pct_change_from_prev_year": "-0.90"
 },
 {
 "region": "Basin and Range",
 "year": "2015",
 "total_cost": 278.92,
 "pct_change_from_prev_year": "-6.99"
 },
 {
 "region": "Basin and Range",
 "year": "2016",
 "total_cost": 260.7,
 "pct_change_from_prev_year": "-6.53"
 },
 {
 "region": "Basin and Range",
 "year": "2017",
 "total_cost": 305.38,
 "pct_change_from_prev_year": "17.14"
 },
 {
 "region": "Basin and Range",
 "year": "2018",
 "total_cost": 313.12,
 "pct_change_from_prev_year": "2.53"
 },
 {
 "region": "Basin and Range",
 "year": "2019",
 "total_cost": 322.98,
 "pct_change_from_prev_year": "3.15"
 },
 {
 "region": "Basin and Range",
 "year": "2020",
 "total_cost": 301.84,
 "pct_change_from_prev_year": "-6.55"
 },
 {
 "region": "Basin and Range",
 "year": "2021",
 "total_cost": 337.94000000000005,
 "pct_change_from_prev_year": "11.96"
 },
 {
 "region": "Basin and Range",
 "year": "2022",
 "total_cost": 464.56,
 "pct_change_from_prev_year": "37.47"
 },
 {
 "region": "Basin and Range",
 "year": "2023",
 "total_cost": 428.78,
 "pct_change_from_prev_year": "-7.70"
 },
 {
 "region": "Basin and Range",
 "year": "2024",
 "total_cost": 386.1,
 "pct_change_from_prev_year": "-9.95"
 },
 {
 "region": "Fruitful Rim",
 "year": "1998",
 "total_cost": 216.8,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Fruitful Rim",
 "year": "1999",
 "total_cost": 207.74,
 "pct_change_from_prev_year": "-4.18"
 },
 {
 "region": "Fruitful Rim",
 "year": "2000",
 "total_cost": 219.12,
 "pct_change_from_prev_year": "5.48"
 },
 {
 "region": "Fruitful Rim",
 "year": "2001",
 "total_cost": 232.38,
 "pct_change_from_prev_year": "6.05"
 },
 {
 "region": "Fruitful Rim",
 "year": "2002",
 "total_cost": 223.96000000000004,
 "pct_change_from_prev_year": "-3.62"
 },
 {
 "region": "Fruitful Rim",
 "year": "2003",
 "total_cost": 245.74,
 "pct_change_from_prev_year": "9.72"
 },
 {
 "region": "Fruitful Rim",
 "year": "2004",
 "total_cost": 220.60000000000002,
 "pct_change_from_prev_year": "-10.23"
 },
 {
 "region": "Fruitful Rim",
 "year": "2005",
 "total_cost": 258.7,
 "pct_change_from_prev_year": "17.27"
 },
 {
 "region": "Fruitful Rim",
 "year": "2006",
 "total_cost": 278.20000000000005,
 "pct_change_from_prev_year": "7.54"
 },
 {
 "region": "Fruitful Rim",
 "year": "2007",
 "total_cost": 305.5,
 "pct_change_from_prev_year": "9.81"
 },
 {
 "region": "Fruitful Rim",
 "year": "2008",
 "total_cost": 399.94,
 "pct_change_from_prev_year": "30.91"
 },
 {
 "region": "Fruitful Rim",
 "year": "2009",
 "total_cost": 315.32,
 "pct_change_from_prev_year": "-21.16"
 },
 {
 "region": "Fruitful Rim",
 "year": "2010",
 "total_cost": 301.96,
 "pct_change_from_prev_year": "-4.24"
 },
 {
 "region": "Fruitful Rim",
 "year": "2011",
 "total_cost": 350.88,
 "pct_change_from_prev_year": "16.20"
 },
 {
 "region": "Fruitful Rim",
 "year": "2012",
 "total_cost": 366.18,
 "pct_change_from_prev_year": "4.36"
 },
 {
 "region": "Fruitful Rim",
 "year": "2013",
 "total_cost": 368.32000000000005,
 "pct_change_from_prev_year": "0.58"
 },
 {
 "region": "Fruitful Rim",
 "year": "2014",
 "total_cost": 366.91999999999996,
 "pct_change_from_prev_year": "-0.38"
 },
 {
 "region": "Fruitful Rim",
 "year": "2015",
 "total_cost": 331.65999999999997,
 "pct_change_from_prev_year": "-9.61"
 },
 {
 "region": "Fruitful Rim",
 "year": "2016",
 "total_cost": 311.06,
 "pct_change_from_prev_year": "-6.21"
 },
 {
 "region": "Fruitful Rim",
 "year": "2017",
 "total_cost": 405.16,
 "pct_change_from_prev_year": "30.25"
 },
 {
 "region": "Fruitful Rim",
 "year": "2018",
 "total_cost": 418.18,
 "pct_change_from_prev_year": "3.21"
 },
 {
 "region": "Fruitful Rim",
 "year": "2019",
 "total_cost": 415.14,
 "pct_change_from_prev_year": "-0.73"
 },
 {
 "region": "Fruitful Rim",
 "year": "2020",
 "total_cost": 388.74,
 "pct_change_from_prev_year": "-6.36"
 },
 {
 "region": "Fruitful Rim",
 "year": "2021",
 "total_cost": 439.85999999999996,
 "pct_change_from_prev_year": "13.15"
 },
 {
 "region": "Fruitful Rim",
 "year": "2022",
 "total_cost": 422.15999999999997,
 "pct_change_from_prev_year": "-4.02"
 },
 {
 "region": "Fruitful Rim",
 "year": "2023",
 "total_cost": 389.38,
 "pct_change_from_prev_year": "-7.76"
 },
 {
 "region": "Fruitful Rim",
 "year": "2024",
 "total_cost": 359.3,
 "pct_change_from_prev_year": "-7.73"
 },
 {
 "region": "Heartland",
 "year": "1998",
 "total_cost": 150.38,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Heartland",
 "year": "1999",
 "total_cost": 143.38,
 "pct_change_from_prev_year": "-4.65"
 },
 {
 "region": "Heartland",
 "year": "2000",
 "total_cost": 147.5,
 "pct_change_from_prev_year": "2.87"
 },
 {
 "region": "Heartland",
 "year": "2001",
 "total_cost": 166.2,
 "pct_change_from_prev_year": "12.68"
 },
 {
 "region": "Heartland",
 "year": "2002",
 "total_cost": 140,
 "pct_change_from_prev_year": "-15.76"
 },
 {
 "region": "Heartland",
 "year": "2003",
 "total_cost": 167.84,
 "pct_change_from_prev_year": "19.89"
 },
 {
 "region": "Heartland",
 "year": "2004",
 "total_cost": 175.59999999999997,
 "pct_change_from_prev_year": "4.62"
 },
 {
 "region": "Heartland",
 "year": "2005",
 "total_cost": 199.4,
 "pct_change_from_prev_year": "13.55"
 },
 {
 "region": "Heartland",
 "year": "2006",
 "total_cost": 211.76,
 "pct_change_from_prev_year": "6.20"
 },
 {
 "region": "Heartland",
 "year": "2007",
 "total_cost": 238.6,
 "pct_change_from_prev_year": "12.67"
 },
 {
 "region": "Heartland",
 "year": "2008",
 "total_cost": 343.5,
 "pct_change_from_prev_year": "43.96"
 },
 {
 "region": "Heartland",
 "year": "2009",
 "total_cost": 338.44,
 "pct_change_from_prev_year": "-1.47"
 },
 {
 "region": "Heartland",
 "year": "2010",
 "total_cost": 287.18,
 "pct_change_from_prev_year": "-15.15"
 },
 {
 "region": "Heartland",
 "year": "2011",
 "total_cost": 351.28,
 "pct_change_from_prev_year": "22.32"
 },
 {
 "region": "Heartland",
 "year": "2012",
 "total_cost": 375.62,
 "pct_change_from_prev_year": "6.93"
 },
 {
 "region": "Heartland",
 "year": "2013",
 "total_cost": 375.62,
 "pct_change_from_prev_year": "0.00"
 },
 {
 "region": "Heartland",
 "year": "2014",
 "total_cost": 367.76,
 "pct_change_from_prev_year": "-2.09"
 },
 {
 "region": "Heartland",
 "year": "2015",
 "total_cost": 345.06,
 "pct_change_from_prev_year": "-6.17"
 },
 {
 "region": "Heartland",
 "year": "2016",
 "total_cost": 311.06,
 "pct_change_from_prev_year": "-9.85"
 },
 {
 "region": "Heartland",
 "year": "2017",
 "total_cost": 372.28,
 "pct_change_from_prev_year": "19.68"
 },
 {
 "region": "Heartland",
 "year": "2018",
 "total_cost": 382.70000000000005,
 "pct_change_from_prev_year": "2.80"
 },
 {
 "region": "Heartland",
 "year": "2019",
 "total_cost": 398.44,
 "pct_change_from_prev_year": "4.11"
 },
 {
 "region": "Heartland",
 "year": "2020",
 "total_cost": 370.6600000000001,
 "pct_change_from_prev_year": "-6.97"
 },
 {
 "region": "Heartland",
 "year": "2021",
 "total_cost": 418.80000000000007,
 "pct_change_from_prev_year": "12.99"
 },
 {
 "region": "Heartland",
 "year": "2022",
 "total_cost": 536.04,
 "pct_change_from_prev_year": "27.99"
 },
 {
 "region": "Heartland",
 "year": "2023",
 "total_cost": 489.52,
 "pct_change_from_prev_year": "-8.68"
 },
 {
 "region": "Heartland",
 "year": "2024",
 "total_cost": 440.28,
 "pct_change_from_prev_year": "-10.06"
 },
 {
 "region": "Mississippi Portal",
 "year": "1998",
 "total_cost": 157.5,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Mississippi Portal",
 "year": "1999",
 "total_cost": 151.66000000000003,
 "pct_change_from_prev_year": "-3.71"
 },
 {
 "region": "Mississippi Portal",
 "year": "2000",
 "total_cost": 166.88,
 "pct_change_from_prev_year": "10.04"
 },
 {
 "region": "Mississippi Portal",
 "year": "2001",
 "total_cost": 181.56,
 "pct_change_from_prev_year": "8.80"
 },
 {
 "region": "Mississippi Portal",
 "year": "2002",
 "total_cost": 159.16,
 "pct_change_from_prev_year": "-12.34"
 },
 {
 "region": "Mississippi Portal",
 "year": "2003",
 "total_cost": 173.96,
 "pct_change_from_prev_year": "9.30"
 },
 {
 "region": "Northern Crescent",
 "year": "1998",
 "total_cost": 148.91999999999996,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Northern Crescent",
 "year": "1999",
 "total_cost": 142.24,
 "pct_change_from_prev_year": "-4.49"
 },
 {
 "region": "Northern Crescent",
 "year": "2000",
 "total_cost": 146.82,
 "pct_change_from_prev_year": "3.22"
 },
 {
 "region": "Northern Crescent",
 "year": "2001",
 "total_cost": 164.28,
 "pct_change_from_prev_year": "11.89"
 },
 {
 "region": "Northern Crescent",
 "year": "2002",
 "total_cost": 141.96,
 "pct_change_from_prev_year": "-13.59"
 },
 {
 "region": "Northern Crescent",
 "year": "2003",
 "total_cost": 168.64,
 "pct_change_from_prev_year": "18.79"
 },
 {
 "region": "Northern Crescent",
 "year": "2004",
 "total_cost": 205.56,
 "pct_change_from_prev_year": "21.89"
 },
 {
 "region": "Northern Crescent",
 "year": "2005",
 "total_cost": 231.94,
 "pct_change_from_prev_year": "12.83"
 },
 {
 "region": "Northern Crescent",
 "year": "2006",
 "total_cost": 245.88,
 "pct_change_from_prev_year": "6.01"
 },
 {
 "region": "Northern Crescent",
 "year": "2007",
 "total_cost": 275.78,
 "pct_change_from_prev_year": "12.16"
 },
 {
 "region": "Northern Crescent",
 "year": "2008",
 "total_cost": 392.64,
 "pct_change_from_prev_year": "42.37"
 },
 {
 "region": "Northern Crescent",
 "year": "2009",
 "total_cost": 335.02,
 "pct_change_from_prev_year": "-14.68"
 },
 {
 "region": "Northern Crescent",
 "year": "2010",
 "total_cost": 287,
 "pct_change_from_prev_year": "-14.33"
 },
 {
 "region": "Northern Crescent",
 "year": "2011",
 "total_cost": 348.38,
 "pct_change_from_prev_year": "21.39"
 },
 {
 "region": "Northern Crescent",
 "year": "2012",
 "total_cost": 373,
 "pct_change_from_prev_year": "7.07"
 },
 {
 "region": "Northern Crescent",
 "year": "2013",
 "total_cost": 373.86,
 "pct_change_from_prev_year": "0.23"
 },
 {
 "region": "Northern Crescent",
 "year": "2014",
 "total_cost": 366.9,
 "pct_change_from_prev_year": "-1.86"
 },
 {
 "region": "Northern Crescent",
 "year": "2015",
 "total_cost": 344.88,
 "pct_change_from_prev_year": "-6.00"
 },
 {
 "region": "Northern Crescent",
 "year": "2016",
 "total_cost": 312.88,
 "pct_change_from_prev_year": "-9.28"
 },
 {
 "region": "Northern Crescent",
 "year": "2017",
 "total_cost": 394.17999999999995,
 "pct_change_from_prev_year": "25.98"
 },
 {
 "region": "Northern Crescent",
 "year": "2018",
 "total_cost": 406,
 "pct_change_from_prev_year": "3.00"
 },
 {
 "region": "Northern Crescent",
 "year": "2019",
 "total_cost": 421.6,
 "pct_change_from_prev_year": "3.84"
 },
 {
 "region": "Northern Crescent",
 "year": "2020",
 "total_cost": 393.14,
 "pct_change_from_prev_year": "-6.75"
 },
 {
 "region": "Northern Crescent",
 "year": "2021",
 "total_cost": 440.32000000000005,
 "pct_change_from_prev_year": "12.00"
 },
 {
 "region": "Northern Crescent",
 "year": "2022",
 "total_cost": 562.96,
 "pct_change_from_prev_year": "27.85"
 },
 {
 "region": "Northern Crescent",
 "year": "2023",
 "total_cost": 514.02,
 "pct_change_from_prev_year": "-8.69"
 },
 {
 "region": "Northern Crescent",
 "year": "2024",
 "total_cost": 455.1,
 "pct_change_from_prev_year": "-11.46"
 },
 {
 "region": "Northern Great Plains",
 "year": "1998",
 "total_cost": 101.53999999999999,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Northern Great Plains",
 "year": "1999",
 "total_cost": 96.4,
 "pct_change_from_prev_year": "-5.06"
 },
 {
 "region": "Northern Great Plains",
 "year": "2000",
 "total_cost": 103.54,
 "pct_change_from_prev_year": "7.41"
 },
 {
 "region": "Northern Great Plains",
 "year": "2001",
 "total_cost": 113.42000000000002,
 "pct_change_from_prev_year": "9.54"
 },
 {
 "region": "Northern Great Plains",
 "year": "2002",
 "total_cost": 98.64,
 "pct_change_from_prev_year": "-13.03"
 },
 {
 "region": "Northern Great Plains",
 "year": "2003",
 "total_cost": 120.46,
 "pct_change_from_prev_year": "22.12"
 },
 {
 "region": "Northern Great Plains",
 "year": "2004",
 "total_cost": 131.79999999999998,
 "pct_change_from_prev_year": "9.41"
 },
 {
 "region": "Northern Great Plains",
 "year": "2005",
 "total_cost": 144.82,
 "pct_change_from_prev_year": "9.88"
 },
 {
 "region": "Northern Great Plains",
 "year": "2006",
 "total_cost": 153.12,
 "pct_change_from_prev_year": "5.73"
 },
 {
 "region": "Northern Great Plains",
 "year": "2007",
 "total_cost": 167.04,
 "pct_change_from_prev_year": "9.09"
 },
 {
 "region": "Northern Great Plains",
 "year": "2008",
 "total_cost": 219.5,
 "pct_change_from_prev_year": "31.41"
 },
 {
 "region": "Northern Great Plains",
 "year": "2009",
 "total_cost": 219.62,
 "pct_change_from_prev_year": "0.05"
 },
 {
 "region": "Northern Great Plains",
 "year": "2010",
 "total_cost": 200.38,
 "pct_change_from_prev_year": "-8.76"
 },
 {
 "region": "Northern Great Plains",
 "year": "2011",
 "total_cost": 231.6,
 "pct_change_from_prev_year": "15.58"
 },
 {
 "region": "Northern Great Plains",
 "year": "2012",
 "total_cost": 244.64,
 "pct_change_from_prev_year": "5.63"
 },
 {
 "region": "Northern Great Plains",
 "year": "2013",
 "total_cost": 246.74,
 "pct_change_from_prev_year": "0.86"
 },
 {
 "region": "Northern Great Plains",
 "year": "2014",
 "total_cost": 244.82,
 "pct_change_from_prev_year": "-0.78"
 },
 {
 "region": "Northern Great Plains",
 "year": "2015",
 "total_cost": 228.9,
 "pct_change_from_prev_year": "-6.50"
 },
 {
 "region": "Northern Great Plains",
 "year": "2016",
 "total_cost": 214.95999999999998,
 "pct_change_from_prev_year": "-6.09"
 },
 {
 "region": "Northern Great Plains",
 "year": "2017",
 "total_cost": 245.68,
 "pct_change_from_prev_year": "14.29"
 },
 {
 "region": "Northern Great Plains",
 "year": "2018",
 "total_cost": 258.14,
 "pct_change_from_prev_year": "5.07"
 },
 {
 "region": "Northern Great Plains",
 "year": "2019",
 "total_cost": 264.52,
 "pct_change_from_prev_year": "2.47"
 },
 {
 "region": "Northern Great Plains",
 "year": "2020",
 "total_cost": 244.82,
 "pct_change_from_prev_year": "-7.45"
 },
 {
 "region": "Northern Great Plains",
 "year": "2021",
 "total_cost": 272.82,
 "pct_change_from_prev_year": "11.44"
 },
 {
 "region": "Northern Great Plains",
 "year": "2022",
 "total_cost": 351.59999999999997,
 "pct_change_from_prev_year": "28.88"
 },
 {
 "region": "Northern Great Plains",
 "year": "2023",
 "total_cost": 325.62,
 "pct_change_from_prev_year": "-7.39"
 },
 {
 "region": "Northern Great Plains",
 "year": "2024",
 "total_cost": 293.28,
 "pct_change_from_prev_year": "-9.93"
 },
 {
 "region": "Prairie Gateway",
 "year": "1998",
 "total_cost": 95.82,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Prairie Gateway",
 "year": "1999",
 "total_cost": 92.82,
 "pct_change_from_prev_year": "-3.13"
 },
 {
 "region": "Prairie Gateway",
 "year": "2000",
 "total_cost": 98.98,
 "pct_change_from_prev_year": "6.64"
 },
 {
 "region": "Prairie Gateway",
 "year": "2001",
 "total_cost": 113.73999999999998,
 "pct_change_from_prev_year": "14.91"
 },
 {
 "region": "Prairie Gateway",
 "year": "2002",
 "total_cost": 98.77999999999999,
 "pct_change_from_prev_year": "-13.15"
 },
 {
 "region": "Prairie Gateway",
 "year": "2003",
 "total_cost": 117.96000000000001,
 "pct_change_from_prev_year": "19.42"
 },
 {
 "region": "Prairie Gateway",
 "year": "2004",
 "total_cost": 127.5,
 "pct_change_from_prev_year": "8.09"
 },
 {
 "region": "Prairie Gateway",
 "year": "2005",
 "total_cost": 147.04,
 "pct_change_from_prev_year": "15.33"
 },
 {
 "region": "Prairie Gateway",
 "year": "2006",
 "total_cost": 157.06,
 "pct_change_from_prev_year": "6.81"
 },
 {
 "region": "Prairie Gateway",
 "year": "2007",
 "total_cost": 172.83999999999997,
 "pct_change_from_prev_year": "10.05"
 },
 {
 "region": "Prairie Gateway",
 "year": "2008",
 "total_cost": 230.2,
 "pct_change_from_prev_year": "33.19"
 },
 {
 "region": "Prairie Gateway",
 "year": "2009",
 "total_cost": 194.92,
 "pct_change_from_prev_year": "-15.33"
 },
 {
 "region": "Prairie Gateway",
 "year": "2010",
 "total_cost": 181.52,
 "pct_change_from_prev_year": "-6.87"
 },
 {
 "region": "Prairie Gateway",
 "year": "2011",
 "total_cost": 213.22,
 "pct_change_from_prev_year": "17.46"
 },
 {
 "region": "Prairie Gateway",
 "year": "2012",
 "total_cost": 223.59999999999997,
 "pct_change_from_prev_year": "4.87"
 },
 {
 "region": "Prairie Gateway",
 "year": "2013",
 "total_cost": 224.56,
 "pct_change_from_prev_year": "0.43"
 },
 {
 "region": "Prairie Gateway",
 "year": "2014",
 "total_cost": 222.74,
 "pct_change_from_prev_year": "-0.81"
 },
 {
 "region": "Prairie Gateway",
 "year": "2015",
 "total_cost": 203.44,
 "pct_change_from_prev_year": "-8.66"
 },
 {
 "region": "Prairie Gateway",
 "year": "2016",
 "total_cost": 188.95999999999998,
 "pct_change_from_prev_year": "-7.12"
 },
 {
 "region": "Prairie Gateway",
 "year": "2017",
 "total_cost": 200.74,
 "pct_change_from_prev_year": "6.23"
 },
 {
 "region": "Prairie Gateway",
 "year": "2018",
 "total_cost": 209.56,
 "pct_change_from_prev_year": "4.39"
 },
 {
 "region": "Prairie Gateway",
 "year": "2019",
 "total_cost": 215.62,
 "pct_change_from_prev_year": "2.89"
 },
 {
 "region": "Prairie Gateway",
 "year": "2020",
 "total_cost": 200.04,
 "pct_change_from_prev_year": "-7.23"
 },
 {
 "region": "Prairie Gateway",
 "year": "2021",
 "total_cost": 222.96,
 "pct_change_from_prev_year": "11.46"
 },
 {
 "region": "Prairie Gateway",
 "year": "2022",
 "total_cost": 330.12,
 "pct_change_from_prev_year": "48.06"
 },
 {
 "region": "Prairie Gateway",
 "year": "2023",
 "total_cost": 300.91999999999996,
 "pct_change_from_prev_year": "-8.85"
 },
 {
 "region": "Prairie Gateway",
 "year": "2024",
 "total_cost": 276.94000000000005,
 "pct_change_from_prev_year": "-7.97"
 },
 {
 "region": "Southern Seaboard",
 "year": "1998",
 "total_cost": 196.45999999999998,
 "pct_change_from_prev_year": null
 },
 {
 "region": "Southern Seaboard",
 "year": "1999",
 "total_cost": 189.18,
 "pct_change_from_prev_year": "-3.71"
 },
 {
 "region": "Southern Seaboard",
 "year": "2000",
 "total_cost": 195.07999999999998,
 "pct_change_from_prev_year": "3.12"
 },
 {
 "region": "Southern Seaboard",
 "year": "2001",
 "total_cost": 206.36,
 "pct_change_from_prev_year": "5.78"
 },
 {
 "region": "Southern Seaboard",
 "year": "2002",
 "total_cost": 182.24,
 "pct_change_from_prev_year": "-11.69"
 },
 {
 "region": "Southern Seaboard",
 "year": "2003",
 "total_cost": 205.86,
 "pct_change_from_prev_year": "12.96"
 },
 {
 "region": "U.S. total",
 "year": "1998",
 "total_cost": 114.82,
 "pct_change_from_prev_year": null
 },
 {
 "region": "U.S. total",
 "year": "1999",
 "total_cost": 109.63999999999999,
 "pct_change_from_prev_year": "-4.51"
 },
 {
 "region": "U.S. total",
 "year": "2000",
 "total_cost": 116.76,
 "pct_change_from_prev_year": "6.49"
 },
 {
 "region": "U.S. total",
 "year": "2001",
 "total_cost": 129.88,
 "pct_change_from_prev_year": "11.24"
 },
 {
 "region": "U.S. total",
 "year": "2002",
 "total_cost": 114.13999999999999,
 "pct_change_from_prev_year": "-12.12"
 },
 {
 "region": "U.S. total",
 "year": "2003",
 "total_cost": 135.36,
 "pct_change_from_prev_year": "18.59"
 },
 {
 "region": "U.S. total",
 "year": "2004",
 "total_cost": 141.64,
 "pct_change_from_prev_year": "4.64"
 },
 {
 "region": "U.S. total",
 "year": "2005",
 "total_cost": 158.89999999999998,
 "pct_change_from_prev_year": "12.19"
 },
 {
 "region": "U.S. total",
 "year": "2006",
 "total_cost": 170.02,
 "pct_change_from_prev_year": "7.00"
 },
 {
 "region": "U.S. total",
 "year": "2007",
 "total_cost": 186.06,
 "pct_change_from_prev_year": "9.43"
 },
 {
 "region": "U.S. total",
 "year": "2008",
 "total_cost": 251.36,
 "pct_change_from_prev_year": "35.10"
 },
 {
 "region": "U.S. total",
 "year": "2009",
 "total_cost": 225.84,
 "pct_change_from_prev_year": "-10.15"
 },
 {
 "region": "U.S. total",
 "year": "2010",
 "total_cost": 205.56,
 "pct_change_from_prev_year": "-8.98"
 },
 {
 "region": "U.S. total",
 "year": "2011",
 "total_cost": 243.78,
 "pct_change_from_prev_year": "18.59"
 },
 {
 "region": "U.S. total",
 "year": "2012",
 "total_cost": 253.44,
 "pct_change_from_prev_year": "3.96"
 },
 {
 "region": "U.S. total",
 "year": "2013",
 "total_cost": 256.3,
 "pct_change_from_prev_year": "1.13"
 },
 {
 "region": "U.S. total",
 "year": "2014",
 "total_cost": 252.66000000000003,
 "pct_change_from_prev_year": "-1.42"
 },
 {
 "region": "U.S. total",
 "year": "2015",
 "total_cost": 232.7,
 "pct_change_from_prev_year": "-7.90"
 },
 {
 "region": "U.S. total",
 "year": "2016",
 "total_cost": 217.6,
 "pct_change_from_prev_year": "-6.49"
 },
 {
 "region": "U.S. total",
 "year": "2017",
 "total_cost": 245.78000000000003,
 "pct_change_from_prev_year": "12.95"
 },
 {
 "region": "U.S. total",
 "year": "2018",
 "total_cost": 257.52,
 "pct_change_from_prev_year": "4.78"
 },
 {
 "region": "U.S. total",
 "year": "2019",
 "total_cost": 264.46,
 "pct_change_from_prev_year": "2.69"
 },
 {
 "region": "U.S. total",
 "year": "2020",
 "total_cost": 245.84,
 "pct_change_from_prev_year": "-7.04"
 },
 {
 "region": "U.S. total",
 "year": "2021",
 "total_cost": 274.04,
 "pct_change_from_prev_year": "11.47"
 },
 {
 "region": "U.S. total",
 "year": "2022",
 "total_cost": 369.98,
 "pct_change_from_prev_year": "35.01"
 },
 {
 "region": "U.S. total",
 "year": "2023",
 "total_cost": 339.36,
 "pct_change_from_prev_year": "-8.28"
 },
 {
 "region": "U.S. total",
 "year": "2024",
 "total_cost": 308.22,
 "pct_change_from_prev_year": "-9.18"
 }
 ]
 */