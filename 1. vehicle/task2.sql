
-- Мощность двигателя более 150 лошадиных сил.
-- Объем двигателя менее 3 литров.
-- Цену менее 35 тысяч долларов.
SELECT 
    veh.maker,
	veh.model,
	c.horsepower,
	c.engine_capacity,
	veh."type" as vehicle_type
FROM vehicle veh
JOIN car c ON veh.model = c.model 
where c.horsepower > 150 and c.engine_capacity < 3 and c.price < 35000

UNION ALL

-- Мощность двигателя более 150 лошадиных сил.
-- Объем двигателя менее 1,5 литров.
-- Цену менее 20 тысяч долларов.

SELECT 
    veh.maker,
	veh.model,
	m.horsepower,
	m.engine_capacity,
	veh."type" as vehicle_type
FROM vehicle veh
JOIN motorcycle m ON veh.model = m.model 
where m.horsepower > 150 and m.engine_capacity < 1.5 and m.price < 20000

UNION ALL

-- Количество передач больше 18.
-- Цену менее 4 тысяч долларов.

SELECT 
    veh.maker,
	veh.model,
	NULL AS horsepower,
	 NULL AS engine_capacity,
	veh."type" as vehicle_type
FROM vehicle veh
JOIN bicycle b ON veh.model = b.model 
where b.gear_count > 18 and b.price < 4000

order by horsepower desc NULLS LAST


