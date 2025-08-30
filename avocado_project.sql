
-- Preview Data (عرض أول 1000 صف)
SELECT *
FROM `aesthetic-forge-466408-t7.avocado_data.avocado_prices`
LIMIT 1000;

-- 1. متوسط سعر الأفوكادو لكل سنة
SELECT
  year,
  ROUND(AVG(AveragePrice), 2) AS avg_price
FROM `aesthetic-forge-466408-t7.avocado_data.avocado_prices`
GROUP BY year
ORDER BY year;

-- 2. أكثر 5 مناطق مبيعًا للأفوكادو (إجمالي الحجم)
SELECT
  region,
  SUM(Total_Volume) AS total_sales
FROM `aesthetic-forge-466408-t7.avocado_data.avocado_prices`
GROUP BY region
ORDER BY total_sales DESC
LIMIT 5;

-- 3. مقارنة حجم المبيعات بين النوعين (conventional vs organic)
SELECT
  type,
  year,
  SUM(Total_Volume) AS total_sales
FROM `aesthetic-forge-466408-t7.avocado_data.avocado_prices`
GROUP BY type, year
ORDER BY year, type;
