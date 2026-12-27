-- Q1 Give the titles of the albums that have more than 1 CD
select Title, CD_number
from {{ ref('dim_album') }}
where CD_number > 1
