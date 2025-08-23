SELECT * FROM covid_data;

--- Advanced Insights

--1	Show GDP per capita vs total cases (country level).


SELECT location, MAX(total_cases) AS total_cases, 
MAX(gdp_per_capita) AS gdp_per_capita
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY gdp_per_capita DESC;

--2	Show life expectancy vs total deaths (country level).
x
SELECT location, MAX(total_deaths) AS total_deaths, MAX(life_expectancy) AS life_expectancy
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY life_expectancy DESC;

--3	Find the top 5 countries with the highest cases per million population.
SELECT location,MAX(total_cases_per_million)AS highest_cpm
FROM covid_data
where LOCATION IS NOT NULL AND population>0
GROUP BY location
ORDER BY highest_cpm DESC LIMIT 5;

--4	Find the top 5 countries with the highest deaths per million population.
SELECT location,MAX(total_deaths_per_million)AS highest_dpm
FROM covid_data
where LOCATION IS NOT NULL AND population>0
GROUP BY location
ORDER BY highest_dpm DESC LIMIT 5;
--5	Compare population vs vaccinations for each continent.

SELECT continent, 
       SUM(population) AS total_population, 
       SUM(total_vaccinations) AS total_vaccinations
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY total_vaccinations DESC;


