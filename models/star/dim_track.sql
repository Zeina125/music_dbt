select TrackId, Title, Composer
from {{ source('music', 'Track') }}
