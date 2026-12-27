-- Q11 Give the playlists containing songs of artists born before 1990
select distinct p.Name
from {{ source('music', 'Playlist') }} p
join {{ source('music', 'PlaylistTrack') }} pt on pt.PlaylistId = p.PlaylistId
join {{ ref('fact_track') }} f   on f.TrackId = pt.TrackId
join {{ ref('dim_artist') }} ar  on f.ArtistId = ar.ArtistId
where ar.BirthYear < 1990
