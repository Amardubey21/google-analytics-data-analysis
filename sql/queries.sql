-- Device Analysis
SELECT device.deviceCategory AS device, COUNT(*) AS sessions
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_*`
GROUP BY device;

-- Traffic Source
SELECT trafficSource.source AS source, COUNT(*) AS sessions
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_*`
GROUP BY source;

-- Conversion Rate
SELECT COUNTIF(totals.transactions IS NOT NULL) / COUNT(*) AS conversion_rate
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_*`;

-- Revenue by Channel
SELECT trafficSource.medium AS channel,
SUM(totals.totalTransactionRevenue)/1000000 AS revenue
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_*`
GROUP BY channel;

-- Country Analysis
SELECT geoNetwork.country AS country, COUNT(*) AS users
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_*`
GROUP BY country
ORDER BY users DESC
LIMIT 10;
