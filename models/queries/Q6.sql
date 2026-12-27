-- Q6 Give the number of songs produced by each artist
select ar.Name, count(f.TrackId) as nb_songs
from {{ ref('fact_track') }} f
join {{ ref('dim_artist') }} ar on f.ArtistId = ar.ArtistId
group by ar.ArtistId, ar.Name
order by nb_songs desc
