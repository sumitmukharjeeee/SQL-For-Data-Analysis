-- Day 1: SQL SELECT and WHERE basics
-- Practicing against the SQLZoo "world" table (name, continent, population, gdp)

-- 1. Countries with a population over 100 million
SELECT name, population
FROM world
WHERE population > 100000000;

-- 2. Countries in Europe only
SELECT name, population
FROM world
WHERE continent = 'Europe';

-- 3. Countries in Asia with population under 50 million
SELECT name, population
FROM world
WHERE continent = 'Asia' AND population < 50000000;

-- 4. Countries that are either in South America or have GDP over 1 trillion
SELECT name, continent, gdp
FROM world
WHERE continent = 'South America' OR gdp > 1000000000000;

-- 5. Countries whose name starts with 'United'
SELECT name
FROM world
WHERE name LIKE 'United%';

-- 6. Countries whose name contains 'land'
SELECT name
FROM world
WHERE name LIKE '%land%';

-- 7. Countries NOT in Africa
SELECT name, continent
FROM world
WHERE continent <> 'Africa';

-- 8. Large but poor (relatively): population > 200 million, GDP under 1 trillion
SELECT name, population, gdp
FROM world
WHERE population > 200000000 AND gdp < 1000000000000;

-- 9. GDP per capita, only where population is not zero (avoid divide-by-zero)
SELECT name, gdp / population AS gdp_per_capita
FROM world
WHERE population > 0
ORDER BY gdp_per_capita DESC;

-- 10. Countries between 10 million and 50 million people, sorted by population
SELECT name, population
FROM world
WHERE population BETWEEN 10000000 AND 50000000
ORDER BY population;