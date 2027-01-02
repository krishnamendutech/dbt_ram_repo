with dates as(
    select distinct
--to_timestamp(started_at) as started_at,
date(started_at) as date_started_at
from {{ ref('stg_bike') }}
where started_at is not null
--hour(to_timestamp(started_at)) as hour_started_at,
--case
--   when dayname(to_timestamp(started_at)) in ('Sat','Sun')
--    then 'WEEKEND'
--    else 'BUSINESSDAY'
--end as day_type,
--case
--    when month(to_timestamp(started_at)) in (12,1,2)
--        then 'WINTER'
--   when month(to_timestamp(started_at)) in (3,4,5)
--        then 'SPRING'
--    when month(to_timestamp(started_at)) in (6,7,8)
--       then 'SUMMER'
--    else 'AUTUMN'
--end as season_of_year
)

select 
d.date_started_at,
case when dayofweekiso(d.date_started_at) >= 6 then 'WEEEKEND'
    else 'BUSINESSDAY' end as day_type,
s.season_of_year
from dates d left join {{ ref('month_seasons') }} s 
    on s.month_num = month(d.date_started_at)