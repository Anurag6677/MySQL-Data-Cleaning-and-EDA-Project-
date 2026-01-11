-- use world_layoffs; 

-- select *,
-- row_number() OVER (
-- partition by company, location,  industry, total_laid_off, percentage_laid_off, `date`) as row_num
-- from layoffs;


-- WITH dublicate_cte AS
-- (
-- select *,
-- row_number() OVER (
-- partition by company, location,  industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
-- from layoffs
-- )
-- DELETE 
-- from
-- dublicate_cte
-- WHERE row_num > 1;


-- CREATE TABLE `layoffs2` (
--   `company` text,
--   `location` text,
--   `industry` text,
--   `total_laid_off` int DEFAULT NULL,
--   `percentage_laid_off` text,
--   `date` text,
--   `stage` text,
--   `country` text,
--   `funds_raised_millions` int DEFAULT NULL

-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- alter table layoffs2 add column row_num int;
-- insert into layoffs2
-- select *,
-- row_number() OVER (
-- partition by company, location,  industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions)
-- as row_num
-- from layoffs;

-- delete from layoffs2
-- where row_num > 1;

-- select * from layoffs2
-- where row_num > 1;

-- select company, TRIM(company)
-- from layoffs2;

-- update layoffs2
-- set company = TRIM(company);


-- select industry
-- FROM layoffs2
-- WHERE industry like 'crypto%';

-- update
-- layoffs2
-- set industry = 'crypto'
-- where industry like 'crypto%';

-- select distinct country, trim(trailing ',' from country)
-- from layoffs
-- order by 1;

-- SELECT DISTINCT country
-- FROM layoffs2
-- ORDER BY country;


-- update layoffs2
-- set country = trim(trailing ',' from country)
-- -- where country like 'United States%';


-- alter table layoffs2
-- modify column `date` date;



-- select t1.industry, t2.industry
-- from layoffs2 t1
-- join layoffs2 t2
-- 	on t1.company = t2.company
-- where (t1.industry is null or t1.industry = '')
-- and t2.industry is not null;



-- update layoffs2 t1
-- join layoffs2 t2
-- 	on t1.company = t2.company
--     set t1.industry = t2.industry
--     where t1.industry is null
-- and t2.industry is not null;

-- update layoffs2
-- set industry = null
-- where industry = ''

-- select * from layoffs2
-- where company = 'airbnb';



-- select*
-- from layoffs2
-- where total_laid_off is null
-- and percentage_laid_off is null;

select * 
from layoffs2;


-- alter table layoffs2
-- drop column row_num;

