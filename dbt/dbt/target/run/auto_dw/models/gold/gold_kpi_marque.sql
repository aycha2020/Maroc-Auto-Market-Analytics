
  
    

        create or replace transient table AUTO_DW.GOLD.gold_kpi_marque
         as
        (select
    marque,
    count(*)                                  as nb_annonces,
    round(avg(prix), 0)                       as prix_moyen,
    round(avg(kilometrage), 0)                as km_moyen,
    round(avg(duree_vente), 0)                as duree_vente_moyenne_jours,
    round(avg(age_vehicule_ans), 1)           as age_moyen,
    sum(case when statut = 'Vendu' then 1 else 0 end)      as nb_vendues,
    sum(case when statut = 'Disponible' then 1 else 0 end) as nb_disponibles
from AUTO_DW.SILVER.silver_voitures
where marque != 'Non renseigné'
group by marque
order by nb_annonces desc
        );
      
  