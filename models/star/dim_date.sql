select distinct
    ProductionYear,
    floor(ProductionYear / 10) * 10 as Decade
from {{ source('music', 'Album') }}
where ProductionYear is not null
