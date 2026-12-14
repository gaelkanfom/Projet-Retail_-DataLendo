# 🛒 Projet DataLendo – Analyse des ventes e-commerce & retail (SQL / PostgreSQL)

## 👤 Contexte du projet

Ce projet simule une mission réelle de **Data Analyst SQL** au sein de l'entreprise fictive **DataLendo**, un distributeur de **produits électroniques** (smartphones, laptops, TV, accessoires) qui vend à travers :

- 🌐 un **site e-commerce**
- 🏬 un réseau de **boutiques physiques**

L'objectif est d'exploiter les données de ventes, de clients, de produits et de paiements afin de produire des **indicateurs commerciaux clés** et des **insights décisionnels** utiles aux directions Commerciale, Marketing et Finance.

Ce projet est conçu pour démontrer mes compétences en :

- SQL appliqué à l'analyse (PostgreSQL)
- Exploration et nettoyage de données
- Analyse des ventes, des produits et des clients
- Traduction de besoins business en requêtes analytiques

---

## 🎯 Objectifs business

La direction de DataLendo souhaite :

- Mesurer le **chiffre d'affaires réellement encaissé**
- Comprendre la **saisonnalité** des ventes (par mois, par jour de la semaine)
- Identifier les **méthodes de paiement** les plus utilisées et les plus rentables
- Repérer les **produits phares** et les **produits à faible rotation**
- Identifier les **meilleurs clients** et les **villes les plus actives**
- Segmenter les clients avec une approche **RFM** (Récence, Fréquence, Montant)

---

## 🗂️ Données utilisées

Le projet repose sur **4 tables**, chargées dans PostgreSQL à partir de fichiers CSV.

| Table       | Volume          |
|-------------|-----------------|
| `clients`   | 5 000 lignes    |
| `ventes`    | 15 000 lignes   |
| `produits`  | 200 lignes      |
| `paiements` | 15 000 lignes   |

### 1️⃣ `clients`

| Colonne             | Type   | Description                         |
|---------------------|--------|-------------------------------------|
| `id_client`         | INT    | Identifiant du client               |
| `nom`               | TEXT   | Nom du client                       |
| `pays`              | TEXT   | Pays                                |
| `ville`             | TEXT   | Ville                               |
| `date_inscription`  | DATE   | Date d'inscription                  |
| `canal_acquisition` | TEXT   | Canal par lequel le client est venu |

### 2️⃣ `produits`

| Colonne         | Type          | Description                                   |
|-----------------|---------------|-----------------------------------------------|
| `id_produit`    | INT           | Identifiant du produit                        |
| `nom_produit`   | TEXT          | Nom du produit                                |
| `categorie`     | TEXT          | Catégorie (smartphones, laptops, TV, etc.)    |
| `prix`          | INT           | Prix unitaire                                 |
| `marge`         | NUMERIC(10,2) | Marge                                         |
| `stock_initial` | INT           | Stock initial                                 |

### 3️⃣ `ventes`

| Colonne         | Type          | Description                              |
|-----------------|---------------|------------------------------------------|
| `id_vente`      | INT           | Identifiant de la vente                  |
| `id_client`     | INT           | Client (→ `clients`)                     |
| `id_produit`    | INT           | Produit (→ `produits`)                   |
| `date_vente`    | DATE          | Date de la vente                         |
| `quantite`      | INT           | Quantité vendue                          |
| `montant_total` | NUMERIC(10,2) | Montant de la vente                      |
| `channel`       | TEXT          | Canal de vente (e-commerce / boutique)   |

### 4️⃣ `paiements`

| Colonne       | Type | Description                              |
|---------------|------|------------------------------------------|
| `id_paiement` | INT  | Identifiant du paiement                  |
| `id_vente`    | INT  | Vente concernée (→ `ventes`)             |
| `methode`     | TEXT | Méthode de paiement                      |
| `statut`      | TEXT | Statut du paiement (`Success`, etc.)     |

### 🔗 Modèle relationnel

```
clients (id_client) ──< ventes >── (id_produit) produits
                          │
                          └──< paiements (id_vente)
```

---

## 🛠️ Outils & technologies

- **PostgreSQL** – stockage et requêtes analytiques
- **VS Code** – environnement de travail
- **SQL** – `JOIN`, `GROUP BY` / `HAVING`, agrégations (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`), fonctions de date (`EXTRACT`, `TO_CHAR`), filtres et tris

---

## 🧭 Démarche analytique

### Partie 1 – Exploration des données

- Comptage des lignes de chaque table
- Affichage d'échantillons (`LIMIT 5`)
- Vérification des valeurs distinctes : pays, catégories de produits, méthodes et statuts de paiement
- Statistiques descriptives sur les ventes (total, moyenne, minimum, maximum)

### Partie 2 – Nettoyage & préparation

- **Filtrage des paiements réussis** (`statut = 'Success'`) : seules les ventes réellement encaissées sont retenues pour les analyses business
- **Contrôle des doublons** sur `id_vente` → aucun doublon détecté
- **Contrôle des valeurs manquantes** (ex. clients sans pays)
- Premières agrégations par pays (chiffre d'affaires et nombre de ventes)

### Partie 3 – Questions business : chiffre d'affaires

- Chiffre d'affaires total encaissé
- Chiffre d'affaires par mois
- Chiffre d'affaires par jour de la semaine
- Nombre de ventes et chiffre d'affaires par méthode de paiement

### Partie 4 – Analyse des produits

- Produits les plus vendus en volume
- Top 10 des produits par panier moyen
- Top 10 des produits les moins vendus

### Partie 5 – Analyse des clients

- Top 10 des clients par chiffre d'affaires
- Top 10 des villes par nombre de ventes
- **RFM simplifié** :
  - **R – Récence** : clients ayant acheté le plus récemment
  - **F – Fréquence** : clients qui achètent le plus souvent
  - **M – Montant** : clients qui dépensent le plus

---

## 📈 Chiffres clés

| Indicateur                                   | Valeur          |
|----------------------------------------------|-----------------|
| Nombre de clients                            | 5 000           |
| Nombre de ventes                             | 15 000          |
| Nombre de produits                           | 200             |
| Montant total des ventes (tous statuts)      | 27 231 220      |
| **Chiffre d'affaires encaissé** (`Success`)  | **23 152 245**  |
| Panier moyen (toutes ventes)                 | 1 815,41        |
| Vente maximale                               | 7 305           |
| Vente minimale                               | 22              |

> 💡 Environ **4,1 millions** (≈ 15 % du montant total) correspondent à des ventes dont le paiement n'a **pas abouti**. D'où l'importance de filtrer sur les paiements réussis avant toute analyse du chiffre d'affaires.

---

## 🧪 Exemple de requête

Chiffre d'affaires encaissé par méthode de paiement :

```sql
SELECT
    p.methode,
    COUNT(v.id_vente)   AS nombre_ventes,
    SUM(v.montant_total) AS chiffre_affaires
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success'
GROUP BY p.methode
ORDER BY chiffre_affaires DESC;
```

---

## 🧠 Insights & recommandations

À partir des analyses, plusieurs pistes peuvent être proposées à la direction :

- **Réduire les paiements échoués** : environ 15 % du montant des ventes n'est pas encaissé. Un audit du tunnel de paiement et des méthodes les plus touchées est prioritaire
- **Piloter les stocks selon la saisonnalité** : anticiper les mois et les jours de forte activité (campagnes, effectifs en boutique)
- **Mettre en avant les produits phares** et revoir le positionnement (prix, visibilité, promotions) des produits à faible rotation
- **Fidéliser les meilleurs clients** identifiés par l'analyse RFM (offres exclusives, programme de fidélité)
- **Cibler les villes les plus actives** pour les actions marketing locales et l'implantation des boutiques

---

## 📁 Structure du projet

```
datalendo/
├── data/
│   ├── clients.csv
│   ├── ventes.csv
│   ├── produits.csv
│   └── paiements.csv
├── sql/
│   └── Projet1_datalendo_final.session.sql
└── README.md
```

---

## ✅ Pourquoi ce projet est pertinent pour un recruteur ?

- ✔️ Cas métier réaliste (e-commerce + retail)
- ✔️ Démarche complète : exploration → nettoyage → analyse → recommandations
- ✔️ Attention portée à la qualité des données (paiements réussis, doublons, valeurs manquantes)
- ✔️ Analyses orientées business : ventes, produits, clients, RFM
- ✔️ Insights directement exploitables par les équipes Commerciale et Marketing

---

## 👨‍💻 Auteur

**Urbain G. KANFOM**
*Data Analyst | SQL | Power BI | Excel*
