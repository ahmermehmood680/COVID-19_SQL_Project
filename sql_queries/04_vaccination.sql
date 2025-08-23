--	4. Vaccination Analysis

--	1 Show total vaccinations worldwide.

SELECT * FROM covid_data;

SELECT 	SUM(total_vaccinations)AS vacc_worldwide
FROM covid_data
WHERE location IS NOT NULL;







--	2 Show total vaccinations per continent.

SELECT continent, SUM(total_vaccinations) AS vaccinations_per_continent
FROM covid_data
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY vaccinations_per_continent;



--3	Find the country with the highest total vaccinations.
SELECT location, MAX(total_vaccinations)AS highest_vaccinations
FROM  covid_data
WHERE location IS NOT NULL
GROUP BY location
ORDER BY highest_vaccinations DESC;








--4	Find the country with the highest vaccination rate (people fully vaccinated / population * 100).

SELECT location,
       MAX(people_fully_vaccinated * 100.0 / population) AS vaccination_rate
FROM covid_data
WHERE continent IS NOT NULL AND population > 0
GROUP BY location
ORDER BY vaccination_rate DESC
LIMIT 1;


--5	 Show top 10 countries by vaccination rate.*/

SELECT location,
       MAX(people_fully_vaccinated * 100.0 / population) AS vaccination_rate
FROM covid_data
WHERE continent IS NOT NULL AND population > 0
GROUP BY location
ORDER BY vaccination_rate DESC
LIMIT 25;

