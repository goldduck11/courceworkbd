with car_distinct as (select c.name          as car_name,
                             c.class         as car_class,
                             avg(r.position) as average_position,
                             count(r.race)   as race_count,
                             cl.country      as car_country
                      from results as r
                               left join cars as c on c.name = r.car
                               left join classes as cl on cl.class = c.class
                      group by car_name, car_country
),
filtered_cars AS (
     SELECT *,
            count(*) OVER (PARTITION BY car_class) as total_races,
            count(*) FILTER (WHERE average_position > 3)
                OVER (PARTITION BY car_class) AS low_position_count
     FROM car_distinct
 )
select * from filtered_cars
where low_position_count > 0 and average_position > 3
order by low_position_count;