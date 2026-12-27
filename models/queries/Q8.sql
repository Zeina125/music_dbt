-- Q8 Give the names of all the playlists with songs longer than 4 minutes
select distinct p.Name
from {{ source('music', 'Playlist') }} p
join {{ source('music', 'PlaylistTrack') }} pt on pt.PlaylistId = p.PlaylistId
join {{ ref('fact_track') }} f on f.TrackId = pt.TrackId
where f.Milliseconds > 240000   -- 4 min = 4 * 60 * 1000 ms
