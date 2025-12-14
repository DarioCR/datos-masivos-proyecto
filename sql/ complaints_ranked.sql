SELECT Company, COUNT(*) AS total
FROM complaints_dataset.complaints_clean
GROUP BY Company
ORDER BY total DESC
LIMIT 10;