with customer_booking as (
    select
        c.id_customer,
        c.name,
        count(b.id_booking)        as total_bookings,
        sum(r.price)               AS total_spent,
        count(distinct r.id_hotel) as unique_hotels
    from customer c
        join public.booking b on c.id_customer = b.id_customer
        join public.room r on r.id_room = b.id_room
    group by c.id_customer
),
more_2_reservation as (
    select *
    from customer_booking
        where total_bookings > 2
        and unique_hotels > 1
),
more_500_dollars_all_reservation as (
    select *
    from more_2_reservation
        where total_spent > 500
)
select *
from more_500_dollars_all_reservation;