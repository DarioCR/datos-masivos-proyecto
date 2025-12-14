CREATE OR REPLACE TABLE complaints_dataset.complaints_clean AS
SELECT
  DATE(`Date received`) AS date,
  Product,
  Company,
  State,
  `ZIP code`,
  Issue,
  LOWER(`Consumer complaint narrative`) AS narrative_clean
FROM complaints_dataset.complaints
WHERE State IS NOT NULL;
