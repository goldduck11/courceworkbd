
with car_distinct as ( 
	select c.name as car_name, c.class as car_class,
		avg(r.position) as average_position, count(r.race) as race_count, cl.country as car_country
	from results as r
	left join cars as c on c.name = r.car
	left join classes as cl on cl.class = c.class
	group by car_name, car_class, car_country
)
select * from car_distinct as cd
WHERE cd.average_position = (
    SELECT MIN(average_position) 
    FROM car_distinct 
    WHERE car_class = cd.car_class
)
order by cd.average_position, car_name
limit 1