-- Q10 Give the average size of the songs by musical genre
select g.Name, avg(f.Bytes) as avg_size_bytes
from {{ ref('fact_track') }} f
join {{ ref('dim_genre') }} g on f.GenreId = g.GenreId
group by g.Name
order by avg_size_bytes desc
