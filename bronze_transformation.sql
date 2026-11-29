create streaming live table lakeflow_dlt_uc.bronze.fact_sales
comment "Raw fact_sales from volume to bronze schema"
as
select * from cloud_files(
'/Volumes/lakeflow_dlt_uc/landing_zone/fact_and_dimensions_files/fact_sales',
'csv',
map('header','true')
);

create streaming live table lakeflow_dlt_uc.bronze.product
comment "Raw product from volume to bronze schema"
as
select * from cloud_files(
'/Volumes/lakeflow_dlt_uc/landing_zone/fact_and_dimensions_files/dim_product',
'csv',
map('header','true')
);


create streaming live table lakeflow_dlt_uc.bronze.customer
comment "Raw customer from volume to bronze schema"
as
select * from cloud_files(
'/Volumes/lakeflow_dlt_uc/landing_zone/fact_and_dimensions_files/dim_customer',
'csv',
map('header','true')
);

create streaming live table lakeflow_dlt_uc.bronze.region
comment "Raw region from volume to bronze schema"
as
select * from cloud_files(
'/Volumes/lakeflow_dlt_uc/landing_zone/fact_and_dimensions_files/dim_region',
'csv',
map('header','true')
);

