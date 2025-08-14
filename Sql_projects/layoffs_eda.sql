-- EDA using mySql
select *
from layoffs_staging2;

-- Looking max num of people who laid off and max percentage laid off
select max(total_laid_off) , max(percentage_laid_off)
from layoffs_staging2;


-- Looking into companies who laid off 100% of employees
select *
from layoffs_staging2
where percentage_laid_off = 1
order by total_laid_off desc;

-- Looking into companies who laid off max people in total
select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

-- Lookin when laid offs started and ended
select  min(`date`) , max(`date`)
from layoffs_staging2;


-- Looking into which industry laid oof the most people
select industry, sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc;


select *
from layoffs_staging2;

-- Looking into which country laid oof the most people
select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;


-- Looking into in which year the most people where laid oof
select year(`date`), sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 1 desc;

-- Looking into in which stage the most people where laid oof
select stage, sum(total_laid_off)
from layoffs_staging2
group by stage
order by 2 desc;


select company, avg(percentage_laid_off)
from layoffs_staging2
group by company
order by 2 desc;



select substring(`date`, 1, 7)  as `month` , sum(total_laid_off)
from layoffs_staging2
where substring(`date`, 1, 7) is not null
group by `month`
order by 1 asc
;

with Rolling_total as 
(
select substring(`date`, 1, 7)  as `month` , sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`, 1, 7) is not null
group by `month`
order by 1 asc
)
select `month`, total_off
,sum(total_off)  over(order by `month`)  as rolling_total
from Rolling_total;


select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;


select company, year(`date`) ,sum(total_laid_off)
from layoffs_staging2
group by company , year(`date`)
order by 3 desc;

with Company_year (company , years , total_laid_off) as
(
select company, year(`date`) ,sum(total_laid_off)
from layoffs_staging2
group by company , year(`date`)
) , Company_year_rank as 
(select * , 
dense_rank() over (partition by years order by total_laid_off desc) as ranking
from Company_year
where years is not null
)
select * 
from Company_year_rank
where ranking <=5;