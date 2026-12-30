with daily_weather as(
    select 
    date(time) as daily_weather,
    cityname as city,
    weather,
    temp,
    pressure,
    humidity,
    clouds 

    from {{ source('my_source', 'weather_data') }}
)

select * from daily_weather