SELECT date, COUNT(*) AS total
FROM complaints_dataset.complaints_clean
GROUP BY date
ORDER BY date;
