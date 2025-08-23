CREATE TABLE covid_data (
    iso_code TEXT,
    continent TEXT,
    location TEXT,
    date DATE,
    total_cases REAL,
    new_cases REAL,
    total_deaths REAL,
    new_deaths REAL,
    total_cases_per_million REAL,
    new_cases_per_million REAL,
    total_deaths_per_million REAL,
    new_deaths_per_million REAL,
    total_tests REAL,
    new_tests REAL,
    total_vaccinations REAL,
    people_vaccinated REAL,
    people_fully_vaccinated REAL,
    new_vaccinations REAL,
    gdp_per_capita REAL,
    life_expectancy REAL,
    population REAL
);

SELECT * FROM covid_data;
SELECT COUNT(*) FROM covid_data;
