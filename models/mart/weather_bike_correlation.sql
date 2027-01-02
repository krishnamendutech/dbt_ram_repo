{{
    config(
        materialized = 'table'
    )
}}

with CTE as(
    select 
    t.*,
    w.daily_weather_date, w.dominant_weather, w.avg_temp, w.avg_pressure,
    w.avg_humidity, w.avg_clouds
    from {{ ref('trip_fact') }} t
    left join {{ ref('dominant_weather') }} w 
    on t.TRIP_DATE = w.DAILY_WEATHER_DATE

    order by TRIP_DATE desc
)

select * from CTE