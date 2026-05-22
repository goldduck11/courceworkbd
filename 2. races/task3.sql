
with car_distinct as ( 
	select c.name as car_name, c.class as car_class,
		avg(r.position) as average_position, count(r.race) as race_count, cl.country as car_country
	from results as r
	left join cars as c on c.name = r.car
	left join classes as cl on cl.class = c.class
	group by car_name, car_class, car_country
),
evaluate_total_races as (
	select c.class as car_class, count(r.race) as total_races from results as r
	left join cars c on c.name = r.car
	group by c.class
	
)
select car_name, cd.car_class, average_position, race_count, car_country, tr.total_races from car_distinct as cd
join evaluate_total_races tr on tr.car_class = cd.car_class
WHERE cd.average_position = (
    SELECT MIN(race_count) 
    FROM car_distinct 
    WHERE car_class = cd.car_class
)
