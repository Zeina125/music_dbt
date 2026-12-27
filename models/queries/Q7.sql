-- Q7 Give the genre of music most listened to in the 2000s
-- (no "listens" column: we count the songs of each genre produced in 2000-2009)
select g.Name, count(*) as nb_songs
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on f.GenreId = g.GenreId
where f.ProductionYear between 2000 and 2009
group by g.Name
order by nb_songs desc
limit 1
