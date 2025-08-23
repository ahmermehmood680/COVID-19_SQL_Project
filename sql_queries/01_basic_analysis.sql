/*SELECT * FROM covid_data;

-
--1	Count total rows in the dataset.
SELECT COUNT(*) FROM covid_data;

--	2 Find the earliest and latest date in the dataset.
SELECT MIN(date) AS start_date, MAX(date) AS end_date
FROM covid_data;

SELECT DISTINCT location AS TOTAL_COUNTRIES
FROM covid_data
WHERE continent IS NOT NULL
ORDER BY location;

--3	Count the number of unique countries.
SELECT COUNT(DISTINCT location) AS unique_countries
FROM covid_data
	WHERE continent IS NOT NULL;

--4	Show the list of all unique countries (alphabetical).
SELECT DISTINCT location AS unique_countires
FROM covid_data
ORDER BY location ASC;

--	5 Count the number of unique continents.
SELECT COUNT(DISTINCT continent) AS unique_continents 
FROM covid_data;

--	6 Show the list of all unique continents
SELECT DISTINCT continent AS unique_continent
FROM covid_data
WHERE continent IS NOT NULL
ORDER BY unique_continent ASC;*/

-- 01 Basic Analysis (combined export)

SELECT 'Total Rows in Dataset' AS metric, COUNT(*)::text AS value
FROM covid_data

UNION ALL

SELECT 'Earliest Date', MIN(date)::text FROM covid_data
UNION ALL
SELECT 'Latest Date', MAX(date)::text FROM covid_data

UNION ALL

SELECT 'Unique Countries', COUNT(DISTINCT location)::text
FROM covid_data WHERE continent IS NOT NULL

UNION ALL

SELECT 'List of Countries', STRING_AGG(DISTINCT location, ', ' ORDER BY location)
FROM covid_data WHERE continent IS NOT NULL

UNION ALL

SELECT 'Unique Continents', COUNT(DISTINCT continent)::text FROM covid_data

UNION ALL

SELECT 'List of Continents', STRING_AGG(DISTINCT continent, ', ' ORDER BY continent)
FROM covid_data WHERE continent IS NOT NULL;



