select MediaTypeId, Name
from {{ source('music', 'MediaType') }}
