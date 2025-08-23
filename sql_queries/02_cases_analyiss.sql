


		--	Cases Analysis

--	1Show the total COVID cases worldwide


SELECT SUM(total_cases) AS worldwide_cases
FROM covid_data;

--	2Show the total deaths worldwide.


SELECT SUM(total_deaths) AS worldwide_death
FROM covid_data;

--	3 Calculate the worldwide death percentage

SELECT (SUM(total_deaths) * 100.0 / SUM(total_cases)) AS worldwide_death_percentage
FROM covid_data
WHERE continent IS NOT NULL;

--4 Find the country with the highest total cases.
SELECT * FROM covid_data;
SELECT location, MAX(total_cases)AS highest_total_cases
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY  location
order by highest_total_cases DESC;


--	5 Find the country with the highest total deaths.

SELECT location,MAX(total_deaths) AS highest_total_deaths
FROM covid_data
GROUP BY location
ORDER BY highest_total_deaths DESC;


SELECT location, MAX(total_deaths) AS highest_total_deaths
FROM covid_data
WHERE continent IS NOT NULL
  AND total_deaths IS NOT NULL
GROUP BY location
ORDER BY highest_total_deaths DESC
LIMIT 1;

--	6 Find the country with the highest death percentage.
SELECT location, 
       MAX((total_deaths * 100.0) / NULLIF(total_cases, 0)) AS death_percentage
FROM covid_data
WHERE continent IS NOT NULL
 AND total_cases IS NOT NULL
GROUP BY location
ORDER BY death_percentage DESC
LIMIT 1;


--7 Show top 10 countries by total cases.
SELECT location, MAX(total_cases) AS total_cases
FROM covid_data
GROUP BY location
ORDER BY total_cases DESC LIMIT 60;

--8	Show top 10 countries by total deaths.

SELECT location, MAX(total_deaths) AS total_deaths
FROM covid_data
GROUP BY location
ORDER BY total_deaths DESC LIMIT 40;

 /*03_continent_analysis.sql# continent-level queries
│   ├── 04_vaccination.sql       # vaccination-related queries
│   ├── 05_advanced_insights.sql

	*/	