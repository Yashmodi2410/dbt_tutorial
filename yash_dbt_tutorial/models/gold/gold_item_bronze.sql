with dedup_query as (
SELECT  
    *,
    row_number() over(partition by id order by updateDate desc) as dedup_id
FROM {{ source('bronze_source', 'item') }}
)
select 
    id, name, category, updateDate
from dedup_query
where dedup_id = 1