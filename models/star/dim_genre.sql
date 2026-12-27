select GenreId, Name
from {{ source('music', 'Genre') }}
