select veh.maker, moto.model 
from public.motorcycle as moto
left join Vehicle as veh on veh.model = moto.model
where moto.horsepower > 150 and moto.price < 20000 and moto.type = 'Sport'
order by moto.horsepower DESC