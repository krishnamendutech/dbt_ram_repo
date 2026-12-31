with trips as(
select
    ride_id,
    start_station_id,
    end_station_id,
    member_casual,
    to_timestamp(started_at) as start_time,
    to_timestamp(ended_at) as end_time,
    date(to_timestamp(started_at)) as trip_date,
    timestampdiff(second,start_time,end_time) as trip_duration_seconds
from {{ ref('stg_bike') }}
)

select * from trips