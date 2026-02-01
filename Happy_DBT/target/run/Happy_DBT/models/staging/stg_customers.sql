
  create view `my-dbt-db`.`stg_customers__dbt_tmp`
    
    
  as (
    with source as (
    select * from `my_dbt_db`.`raw_customers`
),
renamed as (
    select
        id as customer_id,
        name as customer_name
    from source
)
select * from renamed
  );