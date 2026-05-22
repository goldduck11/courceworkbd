WITH hotel_cost_distribution AS (
    SELECT
        h.id_hotel,
        case 
            when avg(r.price) < 175 then 1
            when avg(r.price) < 250 then 2
            else 3
            end as hotel_rank
    FROM hotel h
             JOIN room r on r.id_hotel = h.id_hotel
    GROUP BY h.id_hotel
),
     customer_stats AS (
         SELECT
             c.id_customer,
             c.name,
             max(hcd.hotel_rank) AS preferred_hotel_rank,
             string_agg(DISTINCT h.name, ', ' order by h.name) as visited_hotels
         FROM customer c
                  JOIN booking b on b.id_customer = c.id_customer
                  JOIN room r on r.id_room = b.id_room
                  JOIN hotel h on h.id_hotel = r.id_hotel
                  JOIN hotel_cost_distribution hcd on hcd.id_hotel = h.id_hotel
         GROUP BY c.id_customer, c.name
     ),
     rank_dict AS (
         SELECT 1 AS hotel_rank, 'Дешевый' AS preferred_hotel_type
         UNION ALL
         SELECT 2, 'Средний'
         UNION ALL
         SELECT 3, 'Дорогой'
     )
SELECT
    cs.id_customer,
    cs.name,
    rd.preferred_hotel_type,
    cs.visited_hotels
FROM customer_stats cs
         JOIN rank_dict rd ON rd.hotel_rank = cs.preferred_hotel_rank
ORDER BY cs.preferred_hotel_rank, cs.id_customer;