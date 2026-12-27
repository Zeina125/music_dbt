select AlbumId, Title, ArtistId, ProductionYear, CD_number
from {{ source('music', 'Album') }}
