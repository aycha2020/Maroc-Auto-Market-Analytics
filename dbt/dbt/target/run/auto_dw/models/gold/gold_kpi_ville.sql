
  
    

        create or replace transient table AUTO_DW.GOLD.gold_kpi_ville
         as
        (select
    ville,
    count(*)                                as nb_annonces,
    round(avg(prix), 0)                     as prix_moyen,
    round(avg(duree_vente), 0)              as duree_vente_moyenne_jours,
    sum(case when statut = 'Vendu' then 1 else 0 end) as nb_vendues
from AUTO_DW.SILVER.silver_voitures
where ville != 'Non renseigné'
group by ville
order by nb_annonces desc
        );
      
  