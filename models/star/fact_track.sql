-- Grain: one row = one track of an album (CD)
select
    t.TrackId,
    t.AlbumId,
    a.ArtistId,
    t.GenreId,
    t.MediaTypeId,
    a.ProductionYear,
    t.Milliseconds,
    t.Bytes,
    t.UnitPrice
from {{ source('music', 'Track') }} t
join {{ source('music', 'Album') }} a on t.AlbumId = a.AlbumId
