WITH growth AS (
  SELECT region,
    year,
    value,
    (
      value - LAG(value) OVER (
        PARTITION BY region
        ORDER BY year
      )
    ) / NULLIF(
      LAG(value) OVER (
        PARTITION BY region
        ORDER BY year
      ),
      0
    ) AS growth_rate
  FROM crop_enterprise_economics
)
SELECT region,
  AVG(growth_rate) AS avg_growth,
  AVG(value) AS avg_level
FROM growth
GROUP BY region;
/*
 This query uses a Common Table Expression (CTE) to construct derived 
 financial metrics before aggregation. Within the CTE, a window function (LAG)
 is applied—partitioned by region and ordered by year—to compute a 
 year-over-year growth rate for each region. The use of NULLIF in the 
 denominator prevents division-by-zero errors and correctly treats undefined 
 growth periods as NULL. In the outer query, the results of the CTE are 
 aggregated at the regional level, producing the average growth rate and the 
 average value (level) for each region. This approach cleanly separates metric 
 construction from summarization and enables a robust financial comparison of 
 regions based on both long-term scale and performance.
 */
/*
 [
 {
 "region": "Basin and Range",
 "avg_growth": 22.46211398248621,
 "avg_level": 90.64933333333335
 },
 {
 "region": "Fruitful Rim",
 "avg_growth": 17.362872753432825,
 "avg_level": 96.39444444444445
 },
 {
 "region": "Heartland",
 "avg_growth": 17.088640565143333,
 "avg_level": 75.34476368159201
 },
 {
 "region": "Mississippi Portal",
 "avg_growth": 20.357373095002355,
 "avg_level": 46.278333333333336
 },
 {
 "region": "Northern Crescent",
 "avg_growth": 18.895312226782554,
 "avg_level": 82.88579874213838
 },
 {
 "region": "Northern Great Plains",
 "avg_growth": 38.48837589349506,
 "avg_level": 73.97502487562191
 },
 {
 "region": "Prairie Gateway",
 "avg_growth": 24.086198189738077,
 "avg_level": 59.82175308641982
 },
 {
 "region": "Southern Seaboard",
 "avg_growth": 16.047799152456793,
 "avg_level": 37.72477777777778
 },
 {
 "region": "U.S. total",
 "avg_growth": 18.381386683805278,
 "avg_level": 65.98433333333335
 }
 ]
 */