with cte as(
    select
to_timestamp(started_at) as started_at,
date(to_timestamp(started_at)) as date_started_at,
hour(to_timestamp(started_at)) as hour_started_at,
case
    when dayname(to_timestamp(started_at)) in ('Sat','Sun')
    then 'WEEKEND'
    else 'BUSINESSDAY'
end as day_type,
--case
--    when month(to_timestamp(started_at)) in (12,1,2)
--        then 'WINTER'
--   when month(to_timestamp(started_at)) in (3,4,5)
--        then 'SPRING'
--    when month(to_timestamp(started_at)) in (6,7,8)
--       then 'SUMMER'
--    else 'AUTUMN'
--end as season_of_year
s.season_of_year
from {{ ref('stg_bike') }} b left join {{ ref('month_seasons') }} s 
    on s.month_num = month(b.started_at)
)

select * from cte