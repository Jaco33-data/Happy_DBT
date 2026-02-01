with invalid_orders as (
    select *
    from `my-dbt-db`.`stg_orders`
    where ordered_at > current_date
)
select count(*)
from invalid_orders
having count(*) > 0