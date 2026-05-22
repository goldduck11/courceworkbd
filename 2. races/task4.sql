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
evaluate_count_car_classes as (
    select cs.*,
           count(*) OVER (PARTITION BY cs.car_class) as class_car_count
    from car_distinct as cs
    order by average_position
    )


select DISTINCT ON (car_class)
    car_name,
    car_class,
    average_position,
    race_count,
    car_country
from evaluate_count_car_classes as evc
where class_car_count > 1
order by car_class, average_position;