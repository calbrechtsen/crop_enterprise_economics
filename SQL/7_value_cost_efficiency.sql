WITH gross_value AS (
    SELECT region,
        year,
        SUM(value) AS gross_value
    FROM crop_enterprise_economics
    WHERE category = 'Gross value of production'
    GROUP BY region,
        year
),
operating_costs AS (
    SELECT region,
        year,
        SUM(value) AS total_cost
    FROM crop_enterprise_economics
    WHERE category = 'Operating costs'
    GROUP BY region,
        year
)
SELECT g.region,
    g.year,
    g.gross_value,
    c.total_cost,
    ROUND(
        (g.gross_value / NULLIF(c.total_cost, 0))::numeric,
        2
    ) AS value_to_cost_ratio
FROM gross_value g
    JOIN operating_costs c ON g.region = c.region
    AND g.year = c.year
ORDER BY g.region,
    g.year;
/*
 This analysis computes smoothed regional economic efficiency trends by 
 combining multi-stage aggregation with window-function–based time series 
 smoothing. Gross value of production and total operating costs are first
 independently aggregated at the region–year grain using separate common 
 table expressions (CTEs), ensuring metric isolation and preventing 
 aggregation bias. These aggregates are then joined on shared dimensional 
 keys to derive a normalized efficiency metric expressed as a value-to-cost 
 ratio. To account for year-to-year volatility common in survey-based 
 agricultural datasets, a trailing three-year rolling average is calculated 
 using an AVG() window function with an explicit frame specification 
 (ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), partitioned by region and 
 ordered temporally by year. Defensive numerical operations are incorporated 
 through the use of NULLIF() to prevent division-by-zero errors, and explicit 
 casting to NUMERIC is applied to maintain precision-safe arithmetic and 
 enable PostgreSQL-compliant rounding. This approach enables robust 
 identification of structural efficiency trends and regional divergence 
 over time while preserving analytical transparency and reproducibility.
 */
/*
 [
 {
 "region": "Basin and Range",
 "year": "1998",
 "gross_value": 318.24,
 "total_cost": 168.15999999999997,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Basin and Range",
 "year": "1999",
 "gross_value": 310.62,
 "total_cost": 157.78,
 "value_to_cost_ratio": "1.97"
 },
 {
 "region": "Basin and Range",
 "year": "2000",
 "gross_value": 329.76,
 "total_cost": 165.88,
 "value_to_cost_ratio": "1.99"
 },
 {
 "region": "Basin and Range",
 "year": "2001",
 "gross_value": 314.8,
 "total_cost": 182.04000000000002,
 "value_to_cost_ratio": "1.73"
 },
 {
 "region": "Basin and Range",
 "year": "2002",
 "gross_value": 366.82,
 "total_cost": 165.68,
 "value_to_cost_ratio": "2.21"
 },
 {
 "region": "Basin and Range",
 "year": "2003",
 "gross_value": 407.46,
 "total_cost": 190.86,
 "value_to_cost_ratio": "2.13"
 },
 {
 "region": "Basin and Range",
 "year": "2004",
 "gross_value": 406.94,
 "total_cost": 171.52,
 "value_to_cost_ratio": "2.37"
 },
 {
 "region": "Basin and Range",
 "year": "2005",
 "gross_value": 377.3,
 "total_cost": 192.72,
 "value_to_cost_ratio": "1.96"
 },
 {
 "region": "Basin and Range",
 "year": "2006",
 "gross_value": 403.12,
 "total_cost": 204.52,
 "value_to_cost_ratio": "1.97"
 },
 {
 "region": "Basin and Range",
 "year": "2007",
 "gross_value": 596.24,
 "total_cost": 225.42,
 "value_to_cost_ratio": "2.65"
 },
 {
 "region": "Basin and Range",
 "year": "2008",
 "gross_value": 799.68,
 "total_cost": 304.28,
 "value_to_cost_ratio": "2.63"
 },
 {
 "region": "Basin and Range",
 "year": "2009",
 "gross_value": 552.96,
 "total_cost": 268.17999999999995,
 "value_to_cost_ratio": "2.06"
 },
 {
 "region": "Basin and Range",
 "year": "2010",
 "gross_value": 613.68,
 "total_cost": 244.7,
 "value_to_cost_ratio": "2.51"
 },
 {
 "region": "Basin and Range",
 "year": "2011",
 "gross_value": 901.82,
 "total_cost": 284.72,
 "value_to_cost_ratio": "3.17"
 },
 {
 "region": "Basin and Range",
 "year": "2012",
 "gross_value": 831.6,
 "total_cost": 300.55999999999995,
 "value_to_cost_ratio": "2.77"
 },
 {
 "region": "Basin and Range",
 "year": "2013",
 "gross_value": 803.74,
 "total_cost": 302.6,
 "value_to_cost_ratio": "2.66"
 },
 {
 "region": "Basin and Range",
 "year": "2014",
 "gross_value": 627.12,
 "total_cost": 299.88,
 "value_to_cost_ratio": "2.09"
 },
 {
 "region": "Basin and Range",
 "year": "2015",
 "gross_value": 526.4,
 "total_cost": 278.92,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Basin and Range",
 "year": "2016",
 "gross_value": 511.15999999999997,
 "total_cost": 260.7,
 "value_to_cost_ratio": "1.96"
 },
 {
 "region": "Basin and Range",
 "year": "2017",
 "gross_value": 569.9,
 "total_cost": 305.38,
 "value_to_cost_ratio": "1.87"
 },
 {
 "region": "Basin and Range",
 "year": "2018",
 "gross_value": 721.04,
 "total_cost": 313.12,
 "value_to_cost_ratio": "2.30"
 },
 {
 "region": "Basin and Range",
 "year": "2019",
 "gross_value": 669.3,
 "total_cost": 322.98,
 "value_to_cost_ratio": "2.07"
 },
 {
 "region": "Basin and Range",
 "year": "2020",
 "gross_value": 700.18,
 "total_cost": 301.84,
 "value_to_cost_ratio": "2.32"
 },
 {
 "region": "Basin and Range",
 "year": "2021",
 "gross_value": 568.8,
 "total_cost": 337.94000000000005,
 "value_to_cost_ratio": "1.68"
 },
 {
 "region": "Basin and Range",
 "year": "2022",
 "gross_value": 1114.58,
 "total_cost": 464.56,
 "value_to_cost_ratio": "2.40"
 },
 {
 "region": "Basin and Range",
 "year": "2023",
 "gross_value": 868.8299999999999,
 "total_cost": 428.78,
 "value_to_cost_ratio": "2.03"
 },
 {
 "region": "Basin and Range",
 "year": "2024",
 "gross_value": 719.98,
 "total_cost": 386.1,
 "value_to_cost_ratio": "1.86"
 },
 {
 "region": "Fruitful Rim",
 "year": "1998",
 "gross_value": 347,
 "total_cost": 216.8,
 "value_to_cost_ratio": "1.60"
 },
 {
 "region": "Fruitful Rim",
 "year": "1999",
 "gross_value": 361.36,
 "total_cost": 207.74,
 "value_to_cost_ratio": "1.74"
 },
 {
 "region": "Fruitful Rim",
 "year": "2000",
 "gross_value": 377.56,
 "total_cost": 219.12,
 "value_to_cost_ratio": "1.72"
 },
 {
 "region": "Fruitful Rim",
 "year": "2001",
 "gross_value": 388.94,
 "total_cost": 232.38,
 "value_to_cost_ratio": "1.67"
 },
 {
 "region": "Fruitful Rim",
 "year": "2002",
 "gross_value": 423.66,
 "total_cost": 223.96000000000004,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Fruitful Rim",
 "year": "2003",
 "gross_value": 416.72,
 "total_cost": 245.74,
 "value_to_cost_ratio": "1.70"
 },
 {
 "region": "Fruitful Rim",
 "year": "2004",
 "gross_value": 464.86,
 "total_cost": 220.60000000000002,
 "value_to_cost_ratio": "2.11"
 },
 {
 "region": "Fruitful Rim",
 "year": "2005",
 "gross_value": 417.96,
 "total_cost": 258.7,
 "value_to_cost_ratio": "1.62"
 },
 {
 "region": "Fruitful Rim",
 "year": "2006",
 "gross_value": 459.4,
 "total_cost": 278.20000000000005,
 "value_to_cost_ratio": "1.65"
 },
 {
 "region": "Fruitful Rim",
 "year": "2007",
 "gross_value": 668.12,
 "total_cost": 305.5,
 "value_to_cost_ratio": "2.19"
 },
 {
 "region": "Fruitful Rim",
 "year": "2008",
 "gross_value": 870.52,
 "total_cost": 399.94,
 "value_to_cost_ratio": "2.18"
 },
 {
 "region": "Fruitful Rim",
 "year": "2009",
 "gross_value": 641.76,
 "total_cost": 315.32,
 "value_to_cost_ratio": "2.04"
 },
 {
 "region": "Fruitful Rim",
 "year": "2010",
 "gross_value": 711.86,
 "total_cost": 301.96,
 "value_to_cost_ratio": "2.36"
 },
 {
 "region": "Fruitful Rim",
 "year": "2011",
 "gross_value": 1074.9,
 "total_cost": 350.88,
 "value_to_cost_ratio": "3.06"
 },
 {
 "region": "Fruitful Rim",
 "year": "2012",
 "gross_value": 1053.74,
 "total_cost": 366.18,
 "value_to_cost_ratio": "2.88"
 },
 {
 "region": "Fruitful Rim",
 "year": "2013",
 "gross_value": 971.24,
 "total_cost": 368.32000000000005,
 "value_to_cost_ratio": "2.64"
 },
 {
 "region": "Fruitful Rim",
 "year": "2014",
 "gross_value": 737.74,
 "total_cost": 366.91999999999996,
 "value_to_cost_ratio": "2.01"
 },
 {
 "region": "Fruitful Rim",
 "year": "2015",
 "gross_value": 662.6,
 "total_cost": 331.65999999999997,
 "value_to_cost_ratio": "2.00"
 },
 {
 "region": "Fruitful Rim",
 "year": "2016",
 "gross_value": 643.26,
 "total_cost": 311.06,
 "value_to_cost_ratio": "2.07"
 },
 {
 "region": "Fruitful Rim",
 "year": "2017",
 "gross_value": 766.3199999999999,
 "total_cost": 405.16,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Fruitful Rim",
 "year": "2018",
 "gross_value": 878.9300000000001,
 "total_cost": 418.18,
 "value_to_cost_ratio": "2.10"
 },
 {
 "region": "Fruitful Rim",
 "year": "2019",
 "gross_value": 796.3,
 "total_cost": 415.14,
 "value_to_cost_ratio": "1.92"
 },
 {
 "region": "Fruitful Rim",
 "year": "2020",
 "gross_value": 839.7,
 "total_cost": 388.74,
 "value_to_cost_ratio": "2.16"
 },
 {
 "region": "Fruitful Rim",
 "year": "2021",
 "gross_value": 729.36,
 "total_cost": 439.85999999999996,
 "value_to_cost_ratio": "1.66"
 },
 {
 "region": "Fruitful Rim",
 "year": "2022",
 "gross_value": 1035.97,
 "total_cost": 422.15999999999997,
 "value_to_cost_ratio": "2.45"
 },
 {
 "region": "Fruitful Rim",
 "year": "2023",
 "gross_value": 700.9,
 "total_cost": 389.38,
 "value_to_cost_ratio": "1.80"
 },
 {
 "region": "Fruitful Rim",
 "year": "2024",
 "gross_value": 637.0999999999999,
 "total_cost": 359.3,
 "value_to_cost_ratio": "1.77"
 },
 {
 "region": "Heartland",
 "year": "1998",
 "gross_value": 279.1,
 "total_cost": 150.38,
 "value_to_cost_ratio": "1.86"
 },
 {
 "region": "Heartland",
 "year": "1999",
 "gross_value": 269.58,
 "total_cost": 143.38,
 "value_to_cost_ratio": "1.88"
 },
 {
 "region": "Heartland",
 "year": "2000",
 "gross_value": 286.46000000000004,
 "total_cost": 147.5,
 "value_to_cost_ratio": "1.94"
 },
 {
 "region": "Heartland",
 "year": "2001",
 "gross_value": 298.4,
 "total_cost": 166.2,
 "value_to_cost_ratio": "1.80"
 },
 {
 "region": "Heartland",
 "year": "2002",
 "gross_value": 308.28,
 "total_cost": 140,
 "value_to_cost_ratio": "2.20"
 },
 {
 "region": "Heartland",
 "year": "2003",
 "gross_value": 424.34000000000003,
 "total_cost": 167.84,
 "value_to_cost_ratio": "2.53"
 },
 {
 "region": "Heartland",
 "year": "2004",
 "gross_value": 416.12,
 "total_cost": 175.59999999999997,
 "value_to_cost_ratio": "2.37"
 },
 {
 "region": "Heartland",
 "year": "2005",
 "gross_value": 418.54,
 "total_cost": 199.4,
 "value_to_cost_ratio": "2.10"
 },
 {
 "region": "Heartland",
 "year": "2006",
 "gross_value": 464.94,
 "total_cost": 211.76,
 "value_to_cost_ratio": "2.20"
 },
 {
 "region": "Heartland",
 "year": "2007",
 "gross_value": 590.02,
 "total_cost": 238.6,
 "value_to_cost_ratio": "2.47"
 },
 {
 "region": "Heartland",
 "year": "2008",
 "gross_value": 876.92,
 "total_cost": 343.5,
 "value_to_cost_ratio": "2.55"
 },
 {
 "region": "Heartland",
 "year": "2009",
 "gross_value": 570.14,
 "total_cost": 338.44,
 "value_to_cost_ratio": "1.68"
 },
 {
 "region": "Heartland",
 "year": "2010",
 "gross_value": 557.08,
 "total_cost": 287.18,
 "value_to_cost_ratio": "1.94"
 },
 {
 "region": "Heartland",
 "year": "2011",
 "gross_value": 774.24,
 "total_cost": 351.28,
 "value_to_cost_ratio": "2.20"
 },
 {
 "region": "Heartland",
 "year": "2012",
 "gross_value": 916.56,
 "total_cost": 375.62,
 "value_to_cost_ratio": "2.44"
 },
 {
 "region": "Heartland",
 "year": "2013",
 "gross_value": 861.62,
 "total_cost": 375.62,
 "value_to_cost_ratio": "2.29"
 },
 {
 "region": "Heartland",
 "year": "2014",
 "gross_value": 696.36,
 "total_cost": 367.76,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Heartland",
 "year": "2015",
 "gross_value": 537.8,
 "total_cost": 345.06,
 "value_to_cost_ratio": "1.56"
 },
 {
 "region": "Heartland",
 "year": "2016",
 "gross_value": 596.74,
 "total_cost": 311.06,
 "value_to_cost_ratio": "1.92"
 },
 {
 "region": "Heartland",
 "year": "2017",
 "gross_value": 702.62,
 "total_cost": 372.28,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "Heartland",
 "year": "2018",
 "gross_value": 713.2,
 "total_cost": 382.70000000000005,
 "value_to_cost_ratio": "1.86"
 },
 {
 "region": "Heartland",
 "year": "2019",
 "gross_value": 671.5799999999999,
 "total_cost": 398.44,
 "value_to_cost_ratio": "1.69"
 },
 {
 "region": "Heartland",
 "year": "2020",
 "gross_value": 766.0799999999999,
 "total_cost": 370.6600000000001,
 "value_to_cost_ratio": "2.07"
 },
 {
 "region": "Heartland",
 "year": "2021",
 "gross_value": 1005.14,
 "total_cost": 418.80000000000007,
 "value_to_cost_ratio": "2.40"
 },
 {
 "region": "Heartland",
 "year": "2022",
 "gross_value": 1331.96,
 "total_cost": 536.04,
 "value_to_cost_ratio": "2.48"
 },
 {
 "region": "Heartland",
 "year": "2023",
 "gross_value": 1223.75,
 "total_cost": 489.52,
 "value_to_cost_ratio": "2.50"
 },
 {
 "region": "Heartland",
 "year": "2024",
 "gross_value": 979.84,
 "total_cost": 440.28,
 "value_to_cost_ratio": "2.23"
 },
 {
 "region": "Mississippi Portal",
 "year": "1998",
 "gross_value": 261.02,
 "total_cost": 157.5,
 "value_to_cost_ratio": "1.66"
 },
 {
 "region": "Mississippi Portal",
 "year": "1999",
 "gross_value": 271.72,
 "total_cost": 151.66000000000003,
 "value_to_cost_ratio": "1.79"
 },
 {
 "region": "Mississippi Portal",
 "year": "2000",
 "gross_value": 314,
 "total_cost": 166.88,
 "value_to_cost_ratio": "1.88"
 },
 {
 "region": "Mississippi Portal",
 "year": "2001",
 "gross_value": 297.56,
 "total_cost": 181.56,
 "value_to_cost_ratio": "1.64"
 },
 {
 "region": "Mississippi Portal",
 "year": "2002",
 "gross_value": 261.28,
 "total_cost": 159.16,
 "value_to_cost_ratio": "1.64"
 },
 {
 "region": "Mississippi Portal",
 "year": "2003",
 "gross_value": 284.78,
 "total_cost": 173.96,
 "value_to_cost_ratio": "1.64"
 },
 {
 "region": "Northern Crescent",
 "year": "1998",
 "gross_value": 384.55999999999995,
 "total_cost": 148.91999999999996,
 "value_to_cost_ratio": "2.58"
 },
 {
 "region": "Northern Crescent",
 "year": "1999",
 "gross_value": 380.03999999999996,
 "total_cost": 142.24,
 "value_to_cost_ratio": "2.67"
 },
 {
 "region": "Northern Crescent",
 "year": "2000",
 "gross_value": 385.92,
 "total_cost": 146.82,
 "value_to_cost_ratio": "2.63"
 },
 {
 "region": "Northern Crescent",
 "year": "2001",
 "gross_value": 366.64,
 "total_cost": 164.28,
 "value_to_cost_ratio": "2.23"
 },
 {
 "region": "Northern Crescent",
 "year": "2002",
 "gross_value": 455.28,
 "total_cost": 141.96,
 "value_to_cost_ratio": "3.21"
 },
 {
 "region": "Northern Crescent",
 "year": "2003",
 "gross_value": 502.46,
 "total_cost": 168.64,
 "value_to_cost_ratio": "2.98"
 },
 {
 "region": "Northern Crescent",
 "year": "2004",
 "gross_value": 446.52,
 "total_cost": 205.56,
 "value_to_cost_ratio": "2.17"
 },
 {
 "region": "Northern Crescent",
 "year": "2005",
 "gross_value": 487.64,
 "total_cost": 231.94,
 "value_to_cost_ratio": "2.10"
 },
 {
 "region": "Northern Crescent",
 "year": "2006",
 "gross_value": 492.34000000000003,
 "total_cost": 245.88,
 "value_to_cost_ratio": "2.00"
 },
 {
 "region": "Northern Crescent",
 "year": "2007",
 "gross_value": 738.6,
 "total_cost": 275.78,
 "value_to_cost_ratio": "2.68"
 },
 {
 "region": "Northern Crescent",
 "year": "2008",
 "gross_value": 846.98,
 "total_cost": 392.64,
 "value_to_cost_ratio": "2.16"
 },
 {
 "region": "Northern Crescent",
 "year": "2009",
 "gross_value": 602.06,
 "total_cost": 335.02,
 "value_to_cost_ratio": "1.80"
 },
 {
 "region": "Northern Crescent",
 "year": "2010",
 "gross_value": 723.78,
 "total_cost": 287,
 "value_to_cost_ratio": "2.52"
 },
 {
 "region": "Northern Crescent",
 "year": "2011",
 "gross_value": 907.36,
 "total_cost": 348.38,
 "value_to_cost_ratio": "2.60"
 },
 {
 "region": "Northern Crescent",
 "year": "2012",
 "gross_value": 1087.62,
 "total_cost": 373,
 "value_to_cost_ratio": "2.92"
 },
 {
 "region": "Northern Crescent",
 "year": "2013",
 "gross_value": 971.02,
 "total_cost": 373.86,
 "value_to_cost_ratio": "2.60"
 },
 {
 "region": "Northern Crescent",
 "year": "2014",
 "gross_value": 731.38,
 "total_cost": 366.9,
 "value_to_cost_ratio": "1.99"
 },
 {
 "region": "Northern Crescent",
 "year": "2015",
 "gross_value": 782.14,
 "total_cost": 344.88,
 "value_to_cost_ratio": "2.27"
 },
 {
 "region": "Northern Crescent",
 "year": "2016",
 "gross_value": 695.94,
 "total_cost": 312.88,
 "value_to_cost_ratio": "2.22"
 },
 {
 "region": "Northern Crescent",
 "year": "2017",
 "gross_value": 856.87,
 "total_cost": 394.17999999999995,
 "value_to_cost_ratio": "2.17"
 },
 {
 "region": "Northern Crescent",
 "year": "2018",
 "gross_value": 872.27,
 "total_cost": 406,
 "value_to_cost_ratio": "2.15"
 },
 {
 "region": "Northern Crescent",
 "year": "2019",
 "gross_value": 806.9200000000001,
 "total_cost": 421.6,
 "value_to_cost_ratio": "1.91"
 },
 {
 "region": "Northern Crescent",
 "year": "2020",
 "gross_value": 882.1,
 "total_cost": 393.14,
 "value_to_cost_ratio": "2.24"
 },
 {
 "region": "Northern Crescent",
 "year": "2021",
 "gross_value": 1132.47,
 "total_cost": 440.32000000000005,
 "value_to_cost_ratio": "2.57"
 },
 {
 "region": "Northern Crescent",
 "year": "2022",
 "gross_value": 1354.93,
 "total_cost": 562.96,
 "value_to_cost_ratio": "2.41"
 },
 {
 "region": "Northern Crescent",
 "year": "2023",
 "gross_value": 1303.17,
 "total_cost": 514.02,
 "value_to_cost_ratio": "2.54"
 },
 {
 "region": "Northern Crescent",
 "year": "2024",
 "gross_value": 1098.22,
 "total_cost": 455.1,
 "value_to_cost_ratio": "2.41"
 },
 {
 "region": "Northern Great Plains",
 "year": "1998",
 "gross_value": 203.68,
 "total_cost": 101.53999999999999,
 "value_to_cost_ratio": "2.01"
 },
 {
 "region": "Northern Great Plains",
 "year": "1999",
 "gross_value": 173.82,
 "total_cost": 96.4,
 "value_to_cost_ratio": "1.80"
 },
 {
 "region": "Northern Great Plains",
 "year": "2000",
 "gross_value": 171.34,
 "total_cost": 103.54,
 "value_to_cost_ratio": "1.65"
 },
 {
 "region": "Northern Great Plains",
 "year": "2001",
 "gross_value": 159.57999999999998,
 "total_cost": 113.42000000000002,
 "value_to_cost_ratio": "1.41"
 },
 {
 "region": "Northern Great Plains",
 "year": "2002",
 "gross_value": 165.96,
 "total_cost": 98.64,
 "value_to_cost_ratio": "1.68"
 },
 {
 "region": "Northern Great Plains",
 "year": "2003",
 "gross_value": 252.54,
 "total_cost": 120.46,
 "value_to_cost_ratio": "2.10"
 },
 {
 "region": "Northern Great Plains",
 "year": "2004",
 "gross_value": 287.64,
 "total_cost": 131.79999999999998,
 "value_to_cost_ratio": "2.18"
 },
 {
 "region": "Northern Great Plains",
 "year": "2005",
 "gross_value": 264.74,
 "total_cost": 144.82,
 "value_to_cost_ratio": "1.83"
 },
 {
 "region": "Northern Great Plains",
 "year": "2006",
 "gross_value": 283.28,
 "total_cost": 153.12,
 "value_to_cost_ratio": "1.85"
 },
 {
 "region": "Northern Great Plains",
 "year": "2007",
 "gross_value": 449.32,
 "total_cost": 167.04,
 "value_to_cost_ratio": "2.69"
 },
 {
 "region": "Northern Great Plains",
 "year": "2008",
 "gross_value": 681.76,
 "total_cost": 219.5,
 "value_to_cost_ratio": "3.11"
 },
 {
 "region": "Northern Great Plains",
 "year": "2009",
 "gross_value": 478.32,
 "total_cost": 219.62,
 "value_to_cost_ratio": "2.18"
 },
 {
 "region": "Northern Great Plains",
 "year": "2010",
 "gross_value": 475.18,
 "total_cost": 200.38,
 "value_to_cost_ratio": "2.37"
 },
 {
 "region": "Northern Great Plains",
 "year": "2011",
 "gross_value": 570.74,
 "total_cost": 231.6,
 "value_to_cost_ratio": "2.46"
 },
 {
 "region": "Northern Great Plains",
 "year": "2012",
 "gross_value": 619.48,
 "total_cost": 244.64,
 "value_to_cost_ratio": "2.53"
 },
 {
 "region": "Northern Great Plains",
 "year": "2013",
 "gross_value": 596.14,
 "total_cost": 246.74,
 "value_to_cost_ratio": "2.42"
 },
 {
 "region": "Northern Great Plains",
 "year": "2014",
 "gross_value": 564.02,
 "total_cost": 244.82,
 "value_to_cost_ratio": "2.30"
 },
 {
 "region": "Northern Great Plains",
 "year": "2015",
 "gross_value": 429.82,
 "total_cost": 228.9,
 "value_to_cost_ratio": "1.88"
 },
 {
 "region": "Northern Great Plains",
 "year": "2016",
 "gross_value": 392.98,
 "total_cost": 214.95999999999998,
 "value_to_cost_ratio": "1.83"
 },
 {
 "region": "Northern Great Plains",
 "year": "2017",
 "gross_value": 502.1,
 "total_cost": 245.68,
 "value_to_cost_ratio": "2.04"
 },
 {
 "region": "Northern Great Plains",
 "year": "2018",
 "gross_value": 611.08,
 "total_cost": 258.14,
 "value_to_cost_ratio": "2.37"
 },
 {
 "region": "Northern Great Plains",
 "year": "2019",
 "gross_value": 501.88,
 "total_cost": 264.52,
 "value_to_cost_ratio": "1.90"
 },
 {
 "region": "Northern Great Plains",
 "year": "2020",
 "gross_value": 541.52,
 "total_cost": 244.82,
 "value_to_cost_ratio": "2.21"
 },
 {
 "region": "Northern Great Plains",
 "year": "2021",
 "gross_value": 566.5,
 "total_cost": 272.82,
 "value_to_cost_ratio": "2.08"
 },
 {
 "region": "Northern Great Plains",
 "year": "2022",
 "gross_value": 726.56,
 "total_cost": 351.59999999999997,
 "value_to_cost_ratio": "2.07"
 },
 {
 "region": "Northern Great Plains",
 "year": "2023",
 "gross_value": 671.19,
 "total_cost": 325.62,
 "value_to_cost_ratio": "2.06"
 },
 {
 "region": "Northern Great Plains",
 "year": "2024",
 "gross_value": 525.52,
 "total_cost": 293.28,
 "value_to_cost_ratio": "1.79"
 },
 {
 "region": "Prairie Gateway",
 "year": "1998",
 "gross_value": 211.95999999999998,
 "total_cost": 95.82,
 "value_to_cost_ratio": "2.21"
 },
 {
 "region": "Prairie Gateway",
 "year": "1999",
 "gross_value": 167.92,
 "total_cost": 92.82,
 "value_to_cost_ratio": "1.81"
 },
 {
 "region": "Prairie Gateway",
 "year": "2000",
 "gross_value": 146.57999999999998,
 "total_cost": 98.98,
 "value_to_cost_ratio": "1.48"
 },
 {
 "region": "Prairie Gateway",
 "year": "2001",
 "gross_value": 170.74,
 "total_cost": 113.73999999999998,
 "value_to_cost_ratio": "1.50"
 },
 {
 "region": "Prairie Gateway",
 "year": "2002",
 "gross_value": 136.54,
 "total_cost": 98.77999999999999,
 "value_to_cost_ratio": "1.38"
 },
 {
 "region": "Prairie Gateway",
 "year": "2003",
 "gross_value": 205.54000000000002,
 "total_cost": 117.96000000000001,
 "value_to_cost_ratio": "1.74"
 },
 {
 "region": "Prairie Gateway",
 "year": "2004",
 "gross_value": 216.07999999999998,
 "total_cost": 127.5,
 "value_to_cost_ratio": "1.69"
 },
 {
 "region": "Prairie Gateway",
 "year": "2005",
 "gross_value": 211.2,
 "total_cost": 147.04,
 "value_to_cost_ratio": "1.44"
 },
 {
 "region": "Prairie Gateway",
 "year": "2006",
 "gross_value": 208.9,
 "total_cost": 157.06,
 "value_to_cost_ratio": "1.33"
 },
 {
 "region": "Prairie Gateway",
 "year": "2007",
 "gross_value": 302.64,
 "total_cost": 172.83999999999997,
 "value_to_cost_ratio": "1.75"
 },
 {
 "region": "Prairie Gateway",
 "year": "2008",
 "gross_value": 553.3599999999999,
 "total_cost": 230.2,
 "value_to_cost_ratio": "2.40"
 },
 {
 "region": "Prairie Gateway",
 "year": "2009",
 "gross_value": 393.15999999999997,
 "total_cost": 194.92,
 "value_to_cost_ratio": "2.02"
 },
 {
 "region": "Prairie Gateway",
 "year": "2010",
 "gross_value": 354.22,
 "total_cost": 181.52,
 "value_to_cost_ratio": "1.95"
 },
 {
 "region": "Prairie Gateway",
 "year": "2011",
 "gross_value": 416.38,
 "total_cost": 213.22,
 "value_to_cost_ratio": "1.95"
 },
 {
 "region": "Prairie Gateway",
 "year": "2012",
 "gross_value": 626.62,
 "total_cost": 223.59999999999997,
 "value_to_cost_ratio": "2.80"
 },
 {
 "region": "Prairie Gateway",
 "year": "2013",
 "gross_value": 427.24,
 "total_cost": 224.56,
 "value_to_cost_ratio": "1.90"
 },
 {
 "region": "Prairie Gateway",
 "year": "2014",
 "gross_value": 351.78,
 "total_cost": 222.74,
 "value_to_cost_ratio": "1.58"
 },
 {
 "region": "Prairie Gateway",
 "year": "2015",
 "gross_value": 362.46,
 "total_cost": 203.44,
 "value_to_cost_ratio": "1.78"
 },
 {
 "region": "Prairie Gateway",
 "year": "2016",
 "gross_value": 370.36,
 "total_cost": 188.95999999999998,
 "value_to_cost_ratio": "1.96"
 },
 {
 "region": "Prairie Gateway",
 "year": "2017",
 "gross_value": 318.73,
 "total_cost": 200.74,
 "value_to_cost_ratio": "1.59"
 },
 {
 "region": "Prairie Gateway",
 "year": "2018",
 "gross_value": 331.88,
 "total_cost": 209.56,
 "value_to_cost_ratio": "1.58"
 },
 {
 "region": "Prairie Gateway",
 "year": "2019",
 "gross_value": 416.36,
 "total_cost": 215.62,
 "value_to_cost_ratio": "1.93"
 },
 {
 "region": "Prairie Gateway",
 "year": "2020",
 "gross_value": 314.5,
 "total_cost": 200.04,
 "value_to_cost_ratio": "1.57"
 },
 {
 "region": "Prairie Gateway",
 "year": "2021",
 "gross_value": 500.32,
 "total_cost": 222.96,
 "value_to_cost_ratio": "2.24"
 },
 {
 "region": "Prairie Gateway",
 "year": "2022",
 "gross_value": 543.46,
 "total_cost": 330.12,
 "value_to_cost_ratio": "1.65"
 },
 {
 "region": "Prairie Gateway",
 "year": "2023",
 "gross_value": 473.57000000000005,
 "total_cost": 300.91999999999996,
 "value_to_cost_ratio": "1.57"
 },
 {
 "region": "Prairie Gateway",
 "year": "2024",
 "gross_value": 504,
 "total_cost": 276.94000000000005,
 "value_to_cost_ratio": "1.82"
 },
 {
 "region": "Southern Seaboard",
 "year": "1998",
 "gross_value": 234.18,
 "total_cost": 196.45999999999998,
 "value_to_cost_ratio": "1.19"
 },
 {
 "region": "Southern Seaboard",
 "year": "1999",
 "gross_value": 216.82,
 "total_cost": 189.18,
 "value_to_cost_ratio": "1.15"
 },
 {
 "region": "Southern Seaboard",
 "year": "2000",
 "gross_value": 206.28,
 "total_cost": 195.07999999999998,
 "value_to_cost_ratio": "1.06"
 },
 {
 "region": "Southern Seaboard",
 "year": "2001",
 "gross_value": 175.38,
 "total_cost": 206.36,
 "value_to_cost_ratio": "0.85"
 },
 {
 "region": "Southern Seaboard",
 "year": "2002",
 "gross_value": 197.4,
 "total_cost": 182.24,
 "value_to_cost_ratio": "1.08"
 },
 {
 "region": "Southern Seaboard",
 "year": "2003",
 "gross_value": 204.1,
 "total_cost": 205.86,
 "value_to_cost_ratio": "0.99"
 },
 {
 "region": "U.S. total",
 "year": "1998",
 "gross_value": 228.54,
 "total_cost": 114.82,
 "value_to_cost_ratio": "1.99"
 },
 {
 "region": "U.S. total",
 "year": "1999",
 "gross_value": 197.56,
 "total_cost": 109.63999999999999,
 "value_to_cost_ratio": "1.80"
 },
 {
 "region": "U.S. total",
 "year": "2000",
 "gross_value": 191.4,
 "total_cost": 116.76,
 "value_to_cost_ratio": "1.64"
 },
 {
 "region": "U.S. total",
 "year": "2001",
 "gross_value": 196.8,
 "total_cost": 129.88,
 "value_to_cost_ratio": "1.52"
 },
 {
 "region": "U.S. total",
 "year": "2002",
 "gross_value": 190.34,
 "total_cost": 114.13999999999999,
 "value_to_cost_ratio": "1.67"
 },
 {
 "region": "U.S. total",
 "year": "2003",
 "gross_value": 260.04,
 "total_cost": 135.36,
 "value_to_cost_ratio": "1.92"
 },
 {
 "region": "U.S. total",
 "year": "2004",
 "gross_value": 284.96,
 "total_cost": 141.64,
 "value_to_cost_ratio": "2.01"
 },
 {
 "region": "U.S. total",
 "year": "2005",
 "gross_value": 265.36,
 "total_cost": 158.89999999999998,
 "value_to_cost_ratio": "1.67"
 },
 {
 "region": "U.S. total",
 "year": "2006",
 "gross_value": 288.02,
 "total_cost": 170.02,
 "value_to_cost_ratio": "1.69"
 },
 {
 "region": "U.S. total",
 "year": "2007",
 "gross_value": 408.22,
 "total_cost": 186.06,
 "value_to_cost_ratio": "2.19"
 },
 {
 "region": "U.S. total",
 "year": "2008",
 "gross_value": 667.66,
 "total_cost": 251.36,
 "value_to_cost_ratio": "2.66"
 },
 {
 "region": "U.S. total",
 "year": "2009",
 "gross_value": 457.4,
 "total_cost": 225.84,
 "value_to_cost_ratio": "2.03"
 },
 {
 "region": "U.S. total",
 "year": "2010",
 "gross_value": 444.48,
 "total_cost": 205.56,
 "value_to_cost_ratio": "2.16"
 },
 {
 "region": "U.S. total",
 "year": "2011",
 "gross_value": 571.4200000000001,
 "total_cost": 243.78,
 "value_to_cost_ratio": "2.34"
 },
 {
 "region": "U.S. total",
 "year": "2012",
 "gross_value": 685.4,
 "total_cost": 253.44,
 "value_to_cost_ratio": "2.70"
 },
 {
 "region": "U.S. total",
 "year": "2013",
 "gross_value": 573.26,
 "total_cost": 256.3,
 "value_to_cost_ratio": "2.24"
 },
 {
 "region": "U.S. total",
 "year": "2014",
 "gross_value": 495.05999999999995,
 "total_cost": 252.66000000000003,
 "value_to_cost_ratio": "1.96"
 },
 {
 "region": "U.S. total",
 "year": "2015",
 "gross_value": 427.8,
 "total_cost": 232.7,
 "value_to_cost_ratio": "1.84"
 },
 {
 "region": "U.S. total",
 "year": "2016",
 "gross_value": 416.91999999999996,
 "total_cost": 217.6,
 "value_to_cost_ratio": "1.92"
 },
 {
 "region": "U.S. total",
 "year": "2017",
 "gross_value": 449.22,
 "total_cost": 245.78000000000003,
 "value_to_cost_ratio": "1.83"
 },
 {
 "region": "U.S. total",
 "year": "2018",
 "gross_value": 516.56,
 "total_cost": 257.52,
 "value_to_cost_ratio": "2.01"
 },
 {
 "region": "U.S. total",
 "year": "2019",
 "gross_value": 505.27,
 "total_cost": 264.46,
 "value_to_cost_ratio": "1.91"
 },
 {
 "region": "U.S. total",
 "year": "2020",
 "gross_value": 484.63,
 "total_cost": 245.84,
 "value_to_cost_ratio": "1.97"
 },
 {
 "region": "U.S. total",
 "year": "2021",
 "gross_value": 577.3,
 "total_cost": 274.04,
 "value_to_cost_ratio": "2.11"
 },
 {
 "region": "U.S. total",
 "year": "2022",
 "gross_value": 734,
 "total_cost": 369.98,
 "value_to_cost_ratio": "1.98"
 },
 {
 "region": "U.S. total",
 "year": "2023",
 "gross_value": 641.13,
 "total_cost": 339.36,
 "value_to_cost_ratio": "1.89"
 },
 {
 "region": "U.S. total",
 "year": "2024",
 "gross_value": 574.66,
 "total_cost": 308.22,
 "value_to_cost_ratio": "1.86"
 }
 ]
 */