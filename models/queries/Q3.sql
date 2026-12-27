-- Q3 Give the name and the composer of the Rock and Jazz songs
select t.Title, t.Composer, g.Name as Genre
from {{ ref('fact_track') }} f
join {{ ref('dim_track') }} t on f.TrackId = t.TrackId
join {{ ref('dim_genre') }} g on f.GenreId = g.GenreId
where g.Name in ('Rock', 'Jazz')
