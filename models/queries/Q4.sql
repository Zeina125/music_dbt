-- Q4 List the 10 longest albums
select a.Title, sum(f.Milliseconds) as total_duration_ms
from {{ ref('fact_track') }} f
join {{ ref('dim_album') }} a on f.AlbumId = a.AlbumId
group by a.AlbumId, a.Title
order by total_duration_ms desc
limit 10
