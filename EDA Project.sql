select max(total_laid_off), max(percentage_laid_off)
from layoffs2;


with rolling_total as
(
select substring(`date`, 1,7) as `month`, sum(total_laid_off) as total_off
from layoffs2
where substring(`date`,7,1) is not null
group by `month`
order by 1 asc)
select `month`, total_off, sum(total_off) over(order by `month`) as rolling_total
from rolling_total;



select company, year(`date`), sum(total_laid_off)
from layoffs2
group by company, year(`date`)
order by company asc;



with company_year (company, years, total_laid_off) as 
	(select company, year(`date`),
    sum(total_laid_off)
	from layoffs2
	group by company, year(`date`)),
company_year_rank as (
select *, dense_rank() 
	over ( partition by years order by total_laid_off desc)
		as ranking
 from company_year
where years is not null
)
select *from company_year_rank
where ranking <+5;




