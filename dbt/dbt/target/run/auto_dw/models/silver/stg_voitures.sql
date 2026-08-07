
  
    

        create or replace transient table AUTO_DW.SILVER.stg_voitures
         as
        (select
    trim("ID")                    as id,
    trim("Marque")                as marque,
    trim("Modèle")                as modele,
    trim("Carrosserie")           as carrosserie,
    try_to_number("Année")        as annee,
    trim("Carburant")             as carburant,
    trim("Transmission")          as transmission,
    trim("Couleur")               as couleur,
    try_to_number("Kilométrage (km)")  as kilometrage,
    try_to_number("Puissance (CV)")    as puissance,
    try_to_number("Nb Portes")    as nb_portes,
    try_to_number("Nb Places")    as nb_places,
    trim("État")                  as etat,
    trim("Équipements")           as equipements,
    trim("Ville")                 as ville,
    try_to_number("Prix (MAD)")   as prix,
    "Date Mise en Vente"::date    as date_mise_en_vente,
    try_to_number("Durée en Vente (jours)")  as duree_vente,
    trim("Statut")                as statut
from AUTO_DW.BRONZE.cars_dirty
        );
      
  