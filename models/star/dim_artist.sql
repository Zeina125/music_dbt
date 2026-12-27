select ArtistId, Name, BirthYear, Country
from {{ source('music', 'Artist') }}
