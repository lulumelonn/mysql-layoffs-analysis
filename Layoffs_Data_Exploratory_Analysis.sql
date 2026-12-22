-- max layoffs in single event & max % laid off
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

-- Companies who laid off 100% of employees ordered by funds raised
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

-- total layoffs by industry
SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

-- total layoffs by country
SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

-- total layoffs by year
SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR (`date`)
ORDER BY 1 DESC;

-- total layoffs by stage of company 
SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 1 DESC;

-- Total layoffs by month
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`;

WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
)
SELECT `MONTH`, total_off, SUM(total_off) OVER(ORDER BY `MONTH`)
FROM Rolling_Total;

-- total layoffs per company per year
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY company ASC;

-- Top 5 companies by layoffs for each year
-- Step 1: total layoffs per company per year
-- Step 2: rank companies within each year using DENSE_RANK()
-- Step 3: partition by years to see top 5 for each year
WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(
SELECT *, 
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5;

-- My own analysis: Which industries were hit hardest each year? 
-- total layoffs per industry per year
SELECT industry, YEAR(`date`) AS years, SUM(total_laid_off) total_layoffs
FROM layoffs_staging2 
GROUP BY industry, YEAR(`date`)
ORDER BY industry, years;
-- CTE
WITH Industry_Year AS
(
SELECT industry, YEAR(`date`) AS years, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2 
GROUP BY industry, YEAR(`date`)
)
SELECT *
FROM Industry_Year;
-- ranking industries within each year using DENSE_RANK
WITH Industry_Year AS
(
SELECT industry, YEAR(`date`) AS years, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2 
GROUP BY industry, YEAR(`date`)
), Industry_Year_Rank AS 
(
SELECT *,
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_layoffs DESC) AS Industry_Rank
FROM Industry_Year
WHERE years IS NOT NULL
AND industry IS NOT NULL
AND total_layoffs IS NOT NULL
)
SELECT *
FROM Industry_Year_Rank
WHERE Industry_Rank <=3
ORDER BY years, Industry_Rank;