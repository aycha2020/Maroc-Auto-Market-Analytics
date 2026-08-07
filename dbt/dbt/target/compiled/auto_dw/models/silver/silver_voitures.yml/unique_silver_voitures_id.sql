
    
    

select
    id as unique_field,
    count(*) as n_records

from AUTO_DW.SILVER.silver_voitures
where id is not null
group by id
having count(*) > 1


