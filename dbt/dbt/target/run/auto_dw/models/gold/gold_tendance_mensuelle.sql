
  
    

        create or replace transient table AUTO_DW.GOLD.gold_tendance_mensuelle
         as
        (select
    date_trunc('month', date_mise_en_vente)::date as mois,
    count(*)                                       as nb_annonces,
    round(avg(prix), 0)                            as prix_moyen,
    round(avg(duree_vente), 0)                     as duree_vente_moyenne_jours
from AUTO_DW.SILVER.silver_voitures
group by 1
order by 1
        );
      
  