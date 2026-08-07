
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select annee
from AUTO_DW.SILVER.silver_voitures
where annee is null



  
  
      
    ) dbt_internal_test