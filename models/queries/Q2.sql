-- Q2 Give the songs produced in 2000 or 2002
select t.Title, f.ProductionYear
from {{ ref('fact_track') }} f
join {{ ref('dim_track') }} t on f.TrackId = t.TrackId
where f.ProductionYear in (2000, 2002)
