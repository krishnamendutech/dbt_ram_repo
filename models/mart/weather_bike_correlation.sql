{{
    config(
        materialized = 'table'
    )
}}

with CTE as(
    select 
    t.*,
    w.*
    from {{ ref('trip_fact') }} t
    left join {{ ref('dominant_weather') }} w 
    on t.TRIP_DATE = w.DAILY_WEATHER_DATE

    order by TRIP_DATE desc
)

select * from CTE