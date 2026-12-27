-- Q9 Give the songs of Rock whose artists are in France
select t.Title, ar.Name as Artist
from {{ ref('fact_track') }} f
join {{ ref('dim_track') }} t   on f.TrackId = t.TrackId
join {{ ref('dim_genre') }} g   on f.GenreId = g.GenreId
join {{ ref('dim_artist') }} ar on f.ArtistId = ar.ArtistId
where g.Name = 'Rock'
  and ar.Country = 'France'
