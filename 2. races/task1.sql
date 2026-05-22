
with car_distinct as ( 
	select distinct ON(car_class) c.name as car_name, c.class as car_class, avg(r.position) as average_position, count(r.race) as race_count
	from results as r
	join cars as c on c.name = r.car
	group by car_name, car_class
	order by car_class, average_position
)
select * from car_distinct as cd
order by cd.average_position

--Сделал через distinct но когда делал вторую задачи пришёл ещё к такому решению (возможно, оно более более правильное):
-- with car_distinct as ( 
-- 	select c.name as car_name, c.class as car_class, avg(r.position) as average_position, count(r.race) as race_count
-- 	from results as r
-- 	join cars as c on c.name = r.car
-- 	group by car_name, car_class
-- 	order by car_class, average_position
-- )
-- WHERE cd.average_position = (
--     SELECT MIN(average_position) 
--     FROM car_distinct 
--     WHERE car_class = cd.car_class
-- )
-- select * from car_distinct as cd
-- order by cd.average_position