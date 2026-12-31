with trips as
(
select
    ride_id,
    start_station_id,
    end_station_id,
    b.member_casual,
    to_timestamp(started_at) as start_time,
    to_timestamp(ended_at) as end_time,
    date(to_timestamp(started_at)) as trip_date,
    timestampdiff(second,start_time,end_time) as trip_duration_seconds,
    r.rider_label
from {{ ref('stg_bike') }} b 
left join {{ ref('rider_types') }} r on b.member_casual = r.member_casual
)

select * from trips