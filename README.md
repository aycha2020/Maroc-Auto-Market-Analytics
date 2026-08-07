# 🚗 Maroc Auto Market Analytics – Plateforme d'Analyse Décisionnelle du Marché Automobile Marocain

## 📌 Description

**Maroc Auto Market Analytics** est un projet de Data Analytics et de Business Intelligence ayant pour objectif d'analyser le marché automobile marocain à partir d'un jeu de données contenant des informations sur les véhicules, les marques, les villes, les prix et les ventes.

Le projet met en place un pipeline de données complet permettant de nettoyer, transformer et modéliser les données afin de produire un tableau de bord interactif sous **Power BI** destiné à faciliter la prise de décision.

---

# ❓ Problématique

Le marché automobile marocain génère un grand volume d'annonces provenant de différentes sources. Ces données présentent plusieurs difficultés :

* Présence de valeurs manquantes et de doublons.


* Formats de données hétérogènes.


* Difficulté à suivre l'évolution des prix et du taux de vente.


* Absence d'une vision globale du marché.



Sans un processus de transformation des données, il est difficile pour les analystes et les décideurs d'obtenir des indicateurs fiables.

Ce projet répond à cette problématique en développant une solution complète permettant de transformer des données brutes en indicateurs décisionnels exploitables.

---

# 🎯 Objectifs

Les principaux objectifs sont :

* Analyser les tendances du marché automobile marocain.


* Identifier les marques les plus représentées.


* Étudier la répartition géographique des annonces.


* Suivre l'évolution des prix moyens.


* Mesurer le taux de vente.


* Calculer la durée moyenne de vente.


* Construire une architecture décisionnelle basée sur un pipeline automatisé.


* Fournir un tableau de bord interactif facilitant la prise de décision.



---

# 🏗 Architecture du projet

```text
                    Source des données (CSV)
                               │
                               ▼
                  Python / Pandas (Nettoyage)
                               │
                               ▼
                    Snowflake - Bronze Layer
                               │
                               ▼
                          dbt - Staging
                               │
                               ▼
                    Snowflake - Silver Layer
                               │
                               ▼
                          dbt - Gold
                               │
                               ▼
                    Power BI Dashboard
                               │
                               ▼
                     Analystes & Décideurs

```

---

# 🔄 Pipeline de données

Le pipeline suit les étapes suivantes :

1. Chargement des données CSV.


2. Nettoyage et préparation avec Python/Pandas.


3. Chargement dans Snowflake.


4. Transformation avec dbt.


5. Création des modèles Silver et Gold.


6. Visualisation dans Power BI.



---

# 📋 Gestion du projet (Jira)

Le suivi du projet a été réalisé avec **Jira** afin de planifier les tâches, organiser le développement et suivre l'avancement du projet.

Les principales tâches étaient :

* Analyse des besoins
* Préparation des données
* Développement du pipeline
* Création des modèles dbt
* Développement du Dashboard
* Documentation

###  Jira

<img width="1677" height="902" alt="image" src="https://github.com/user-attachments/assets/bdaf2792-41f9-40bc-945e-42206a7a1c50" />

---

# 🌬 Orchestration avec Apache Airflow

Le pipeline est orchestré par **Apache Airflow**.

Le DAG permet de :

* exécuter les scripts Python ;


* lancer les modèles dbt (`dbt seed`, `dbt run`, `dbt test`) ;


* automatiser les traitements ;


* superviser l'exécution des tâches.



###  Apache Airflow


<img width="1909" height="900" alt="image" src="https://github.com/user-attachments/assets/cd45bebe-d121-4e8c-9a52-1e485bc9eea9" />


# 🗄 Transformation des données avec dbt

Les transformations SQL sont réalisées avec **dbt**.

Architecture utilisée :

* **Bronze**

* **Silver**

* **Gold**


Les modèles permettent de :

* nettoyer les données ;


* normaliser les informations ;


* créer des tables analytiques ;


* préparer les données pour Power BI.



---

# 🛠 Technologies utilisées

| Technologie | Rôle |
| --- | --- |
| Python | Nettoyage et préparation des données |
| Pandas | Manipulation des données |
| SQL | Transformation des données |
| dbt | Modélisation des données |
| Snowflake | Data Warehouse |
| Apache Airflow | Orchestration du pipeline |
| PostgreSQL | Métadonnées Airflow |
| Docker | Conteneurisation |
| Power BI | Dashboard interactif |
| Git & GitHub | Versionning et documentation |

---

# 📂 Structure du projet

```text
Maroc-Auto-Market-Analytics/
│
├── airflow/
├── data/
│   ├── raw/
│   └── cleaned/
│
├── dbt/
│
├── notebooks/
│
├── dashboard/
│
├── docs/
│   ├── screenshots/
│   ├── architecture.md
│   ├── pipeline.md
│   └── data_dictionary.md
│
├── docker-compose.yml
├── requirements.txt
└── README.md

```

---

# 📊 Dashboard Power BI

Le rapport Power BI comporte **3 pages interactives**.

## 📍 Page 1 — Analyse du Marché Automobile

KPIs :

* Prix Moyen


* Nombre Total d'Annonces


* Taux de Vente


* Durée Moyenne de Vente



Visualisations :

* Évolution des annonces


* Carte géographique


* Top Marques


* Répartition des ventes



###  Capture Page 1

<img width="1482" height="804" alt="dashboard1" src="https://github.com/user-attachments/assets/125a53cb-3ac4-43d9-aa84-f6fb1e42dcec" />


## 📍 Page 2 — Analyse des Marques et des Villes

KPIs & Indicateurs :

* Nombre de Marques


* Nombre de Villes


* Marque dominante


* Ville la plus active



Visualisations :

* Bar Chart (Nombre d'annonces par ville)


* Scatter Plot (Analyse Prix / Durée par marque)


* Donut Chart (Répartition des ventes par marque)


* Tableau interactif (Top Marques du Marché)



###  Capture Page 2

<img width="1482" height="806" alt="dashboard2" src="https://github.com/user-attachments/assets/67540aeb-ff32-4f10-b89c-713010fd73ba" />


## 📍 Page 3 — Tendances du Marché

Visualisations :

* Évolution mensuelle du nombre d'annonces


* Évolution de la durée moyenne et du prix moyen


* Évolution du prix moyen dans le temps


* Répartition par trimestre


* Évolution cumulée des annonces



###  Capture Page 3

<img width="1509" height="806" alt="dashboard3" src="https://github.com/user-attachments/assets/04d6e639-6739-4d10-ad36-ad21730a927e" />


# 📈 KPIs

* Prix Moyen


* Taux de Vente


* Durée Moyenne de Vente


* Nombre Total d'Annonces


* Nombre de Marques


* Nombre de Villes


* Marque la plus représentée


* Ville la plus active



---

#  Résultats

Grâce à ce projet il est possible de :

* analyser rapidement le marché automobile marocain ;


* identifier les marques les plus présentes ;


* suivre les prix moyens ;


* mesurer le taux de vente ;


* comparer les villes ;


* suivre l'évolution temporelle du marché ;


* aider les décideurs grâce à un tableau de bord interactif.



---

#  Compétences développées

* Data Cleaning


* Data Analysis


* ETL / ELT


* SQL


* Data Warehouse


* dbt


* Snowflake


* Apache Airflow


* Docker


* Power BI


* DAX


* Git & GitHub


* Business Intelligence


* Storytelling



---

# ⚙ Installation

```bash
git clone https://github.com/aycha2020/Maroc-Auto-Market-Analytics.git

cd Maroc-Auto-Market-Analytics

docker compose up -d

dbt run

```

---

#  Auteur

**Aicha Habib**

**Data Analyst**

* GitHub : [https://github.com/aycha2020](https://github.com/aycha2020)
