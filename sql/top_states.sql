SELECT State, COUNT(*) AS total
FROM complaints_dataset.complaints_clean
GROUP BY State
ORDER BY total DESC;