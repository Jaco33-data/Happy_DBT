
  create view `my-dbt-db`.`stg_orders__dbt_tmp`
    
    
  as (
    with source as (
    select * from `my_dbt_db`.`raw_orders`
),
renamed as (
    select
        id as order_id,
        customer as customer_id,
        ordered_at as ordered_at,
        store_id as store_id,
        subtotal as subtotal,
        tax_paid as tax_paid,
        order_total as order_total
    from source
)
select * from renamed
  );