
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select id
from AUTO_DW.SILVER.silver_voitures
where id is null



  
  
      
    ) dbt_internal_test