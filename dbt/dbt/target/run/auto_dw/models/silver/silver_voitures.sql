
  
    

        create or replace transient table AUTO_DW.SILVER.silver_voitures
         as
        (with base as (
    select * from AUTO_DW.SILVER.stg_voitures
),

dedup_strict as (
    select distinct * from base
),

coalesced as (
    select
        id,
        max(marque)              as marque,
        max(modele)               as modele,
        max(carrosserie)          as carrosserie,
        max(annee)                as annee,
        max(carburant)            as carburant,
        max(transmission)         as transmission,
        max(couleur)              as couleur,
        max(kilometrage)          as kilometrage,
        max(puissance)            as puissance,
        max(nb_portes)            as nb_portes,
        max(nb_places)            as nb_places,
        max(etat)                 as etat,
        max(equipements)          as equipements,
        max(ville)                as ville,
        max(prix)                 as prix,
        max(date_mise_en_vente)   as date_mise_en_vente,
        max(duree_vente)          as duree_vente,
        max(statut)               as statut
    from dedup_strict
    group by id
),

bounds_checked as (
    select
        id, marque, modele, carrosserie, carburant, transmission, couleur,
        etat, equipements, ville, statut, date_mise_en_vente,
        case when annee between 1990 and 2026 then annee end        as annee,
        case when prix > 0 then prix end                             as prix,
        case when kilometrage >= 0 then kilometrage end              as kilometrage,
        case when puissance > 0 then puissance end                   as puissance,
        nb_portes, nb_places, duree_vente
    from coalesced
),

medians as (
    select
        marque, modele,
        median(annee)        as med_annee_mm,
        median(kilometrage)  as med_km_mm,
        median(puissance)    as med_puissance_mm,
        median(nb_portes)    as med_portes_mm,
        median(nb_places)    as med_places_mm,
        median(prix)         as med_prix_mm,
        median(duree_vente)  as med_duree_mm
    from bounds_checked
    group by marque, modele
),

global_medians as (
    select
        median(annee)        as g_annee,
        median(kilometrage)  as g_km,
        median(puissance)    as g_puissance,
        median(nb_portes)    as g_portes,
        median(nb_places)    as g_places,
        median(prix)         as g_prix,
        median(duree_vente)  as g_duree,
        dateadd(day, median(datediff(day, '1970-01-01'::date, date_mise_en_vente))::int, '1970-01-01'::date) as g_date
    from bounds_checked
),
imputed as (
    select
        b.id,
        coalesce(b.marque, 'Non renseigné')       as marque,
        coalesce(b.modele, 'Non renseigné')       as modele,
        coalesce(b.carrosserie, 'Non renseigné')  as carrosserie,
        coalesce(b.carburant, 'Non renseigné')    as carburant,
        coalesce(b.transmission, 'Non renseigné') as transmission,
        coalesce(b.couleur, 'Non renseigné')      as couleur,
        coalesce(b.etat, 'Non renseigné')         as etat,
        coalesce(b.equipements, 'Aucun')          as equipements,
        coalesce(b.ville, 'Non renseigné')        as ville,
        coalesce(b.statut, 'Non renseigné')       as statut,
        coalesce(b.date_mise_en_vente, gm.g_date) as date_mise_en_vente,
        round(coalesce(b.annee, m.med_annee_mm, gm.g_annee))              as annee,
        round(coalesce(b.kilometrage, m.med_km_mm, gm.g_km))              as kilometrage,
        round(coalesce(b.puissance, m.med_puissance_mm, gm.g_puissance))  as puissance,
        round(coalesce(b.nb_portes, m.med_portes_mm, gm.g_portes))        as nb_portes,
        round(coalesce(b.nb_places, m.med_places_mm, gm.g_places))        as nb_places,
        round(coalesce(b.prix, m.med_prix_mm, gm.g_prix))                 as prix,
        round(coalesce(b.duree_vente, m.med_duree_mm, gm.g_duree))        as duree_vente,
        array_to_string(array_construct_compact(
            case when b.marque is null then 'marque' end,
            case when b.modele is null then 'modele' end,
            case when b.annee is null then 'annee' end,
            case when b.kilometrage is null then 'kilometrage' end,
            case when b.prix is null then 'prix' end
        ), '; ')  as champs_imputes
    from bounds_checked b
    left join medians m on m.marque = b.marque and m.modele = b.modele
    cross join global_medians gm
)

select
    id,
    marque,
    modele,
    carrosserie,
    annee,
    carburant,
    transmission,
    couleur,
    kilometrage,
    puissance,
    nb_portes,
    nb_places,
    etat,
    equipements,
    ville,
    prix,
    date_mise_en_vente,
    duree_vente,
    statut,
    champs_imputes,
    2026 - annee as age_vehicule_ans,
    case
        when kilometrage > 0 then round(prix / kilometrage, 3)
        else null
    end as prix_au_km,
    array_size(split(equipements, ',')) as nb_equipements
from imputed
        );
      
  