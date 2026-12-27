-- Q5 Give the number of albums produced for each artist
select ar.Name, count(al.AlbumId) as nb_albums
from {{ ref('dim_artist') }} ar
left join {{ ref('dim_album') }} al on al.ArtistId = ar.ArtistId
group by ar.ArtistId, ar.Name
order by nb_albums desc
