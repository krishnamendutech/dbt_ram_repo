with bike as (

    select 
    start_station_id as station_id,
    start_station_name as station_name,
    start_lat as station_lat,
    start_lng as station_lng,
    started_at as seen_at
    from {{ ref('stg_bike') }}
    union all 
    select end_station_id ,
    end_station_name,
    end_lat,
    end_lng,
    ended_at
    from {{ ref('stg_bike') }}
)

select station_id, station_name, station_lat, station_lng
from bike
where station_id is not null