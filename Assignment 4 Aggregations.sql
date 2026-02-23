use world;

## Q1.Count how many cities are there in each country? 

SELECT co.Name AS Country,
       COUNT(ci.ID) AS Number_of_Cities
FROM country co
LEFT JOIN city ci ON co.Code = ci.CountryCode
GROUP BY co.Name
ORDER BY Number_of_Cities DESC;

## Q2.Display all continents having more than 30 countries.

SELECT Continent,
       COUNT(Code) AS Number_of_Countries
FROM country
GROUP BY Continent
HAVING COUNT(Code) > 30;

## Q3. List regions whose total population exceeds 200 million.

SELECT Region,
       SUM(Population) AS Total_Population
FROM country
GROUP BY Region
HAVING SUM(Population) > 200000000;

## Q4.Find the top 5 continents by average GNP per country.

SELECT Continent,
       AVG(GNP) AS Avg_GNP
FROM country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;

## Q5.Find the total number of official languages spoken in each continent.

SELECT co.Continent,
       COUNT(cl.Language) AS Total_Official_Languages
FROM country co
JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY co.Continent;

## Q6.Find the maximum and minimum GNP for each continent.

SELECT Continent,
       MAX(GNP) AS Max_GNP,
       MIN(GNP) AS Min_GNP
FROM country
GROUP BY Continent;

## Q7. Find the country with the highest average city population.

SELECT co.Name AS Country,
       AVG(ci.Population) AS Avg_City_Population
FROM country co
JOIN city ci ON co.Code = ci.CountryCode
GROUP BY co.Name
ORDER BY Avg_City_Population DESC
LIMIT 1;

## Q8.List continents where the average city population is greater than 200,000.

SELECT co.Continent,
       AVG(ci.Population) AS Avg_City_Population
FROM country co
JOIN city ci ON co.Code = ci.CountryCode
GROUP BY co.Continent
HAVING AVG(ci.Population) > 200000;

## Q9.Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.

SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
ORDER BY Avg_Life_Expectancy DESC;

## Q10.Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.

SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
HAVING SUM(Population) > 200000000
ORDER BY Avg_Life_Expectancy DESC
LIMIT 3;