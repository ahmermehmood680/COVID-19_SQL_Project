
--		Continent-Level Analysis

--	01  Show total cases per continent.
SELECT * FROM covid_data;

 SELECT continent,SUM(total_cases) AS per_continent
 FROM covid_data
 WHERE continent IS NOT NULL
 GROUP BY continent
 ORDER BY per_continent;

--2 Show total deaths per continent.
SELECT 	continent,	SUM(total_deaths)AS death_per_continent
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY death_per_continent;

--	3 Show death percentage per continent.
SELECT continent,
       SUM(total_deaths) * 100.0 / SUM(total_cases) AS death_percentage
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY death_percentage DESC;

--	4 Which continent has the highest population in dataset?
SELECT * FROM covid_data;

SELECT continent,SUM (population)AS highest_population
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY highest_population DESC LIMIT 3;


--	5 Which continent has the highest total cases?

SELECT 	continent, SUM(total_cases) AS highest_totalcases
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY highest_totalcases;


-- Which continent has the highest total deaths?


SELECT 	continent, SUM(total_deaths) AS highest_totaldeaths
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY highest_totaldeaths;






 
 