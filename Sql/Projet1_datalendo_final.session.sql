-- Création de la table Clients

CREATE TABLE clients (
id_client INT,
nom TEXT,
pays TEXT,
ville TEXT,
date_inscription DATE,
canal_acquisition TEXT
);

-- Création de la table Paiements

CREATE TABLE paiements (
id_paiement INT,
id_vente INT,
methode TEXT,
statut TEXT
);

-- Création de la table Produits

CREATE TABLE produits (
id_produit INT,
nom_produit TEXT,
categorie TEXT,
prix INT,
marge NUMERIC(10,2),
stock_initial INT
);

-- Création de la table  Ventes

CREATE TABLE ventes (
id_vente INT,
id_client INT,
id_produit INT,
date_vente DATE,
quantite INT,
montant_total NUMERIC(10,2),
channel TEXT
);

SELECT * 
FROM clients

SELECT *
FROM paiements

SELECT *
FROM produits

SELECT *
FROM ventes

-- PARTIE 1 : Exploration de données

-- Step 1 : compter les lignes

-- Compter le nombre de clients : 5000 clients
SELECT COUNT (*) as total_clients
FROM clients

-- Compter le nombre de ventes: 15000 ventes
SELECT COUNT (*) as nombre_ventes
FROM ventes

-- Compter le nombre de produits: 200 produits
SELECT COUNT (*) as nombre_produits
FROM produits

-- Compter le nombre de paiements : 15000 paiements
SELECT COUNT (*) as nombre_paiements
FROM paiements

-- Step 2 : Afficher un échantillon

SELECT * 
FROM clients
LIMIT 5;

SELECT *
FROM paiements
LIMIT 5;

SELECT *
FROM produits
LIMIT 5;

SELECT *
FROM ventes
LIMIT 5;

-- Step 3 : Vérifier les colonnes importantes

-- Voir les pays des clients
SELECT DISTINCT pays 
FROM clients;

-- Vérifier les catégories de produits
SELECT DISTINCT categorie
FROM produits;

-- Vérifier les méthodes de paiement
SELECT DISTINCT methode, statut
FROM paiements;

-- Step 4 : Statistiques simples

-- Montant total des ventes : 27231220.00
SELECT SUM(montant_total) as chiffre_affaires
FROM ventes;

-- Moyenne des ventes : 1815.41
SELECT ROUND(AVG(montant_total),2) as panier_moyen
FROM ventes;

-- Vente maximale : 7305
SELECT ROUND(MAX(montant_total),0) as vente_maximale
FROM ventes;

-- Vente minimale : 22
SELECT ROUND(MIN(montant_total),0) as vente_manimale
FROM ventes;

-- PARTIE 2 : Nettoyage de données

-- Step 1 : Filtrer les paiements réussis 

-- Garder uniquement les ventes avec un paiement réussi

SELECT id_vente, statut
FROM paiements
WHERE statut = 'Success';

SELECT v.*
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success';

-- Step 2 : Vérifier les doublons dans les ventes: aucun doublon

SELECT id_vente, COUNT(*) as nombre_occurence
FROM ventes
GROUP BY id_vente
HAVING COUNT(*)>1;

-- Step 3: Vérifier les valeurs nulles ou manquantes

-- Vérifier les clients sans pays

SELECT *
FROM clients
WHERE pays IS NULL;

-- Step 4 : Préparer les colonnes importantes

-- Total vente par pays

SELECT ROUND(SUM(montant_total),0) as chiffre_affaires, pays 
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
GROUP BY pays; 

SELECT c.pays, COUNT(id_vente) as nombre_ventes
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
GROUP BY c.pays
ORDER BY nombre_ventes DESC;

--PARTIE 5 : Questions business

-- Step 1 : Chiffre d'affaires total : 23152245

SELECT ROUND(SUM(montant_total),0) as chiffre_affaires_total 
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success';

-- Step 2 : Chiffre d'affaires par mois

SELECT DISTINCT date_vente, SUM(montant_total)
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
GROUP BY date_vente;

SELECT EXTRACT(MONTH from date_vente) as mois, SUM(montant_total) as chiffre_affaires
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE statut = 'Success'
GROUP BY mois
ORDER BY mois;

-- Step 3 : Chiffre d'affaires par jour de la semaine

SELECT TO_CHAR(date_vente, 'Day') as jour, SUM(montant_total) as chiffre_affaires
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE statut = 'Success'
GROUP BY jour
ORDER BY chiffre_affaires DESC;

-- Step 4 : Méthodes de paiement et chiffre d'affaires

SELECT 
p.methode,
COUNT(v.id_vente) as nombre_ventes, SUM(montant_total) as chiffre_affaires
FROM ventes v
JOIN paiements p ON v.id_vente = p.id_vente
WHERE statut = 'Success'
GROUP BY p.methode
ORDER BY chiffre_affaires DESC;

-- PARTIE 6 : Analyse des produits

-- Step 1 : Produit le plus vendu en volume

SELECT pr.nom_produit, SUM(v.quantite) as total_vendu
FROM ventes v
JOIN produits pr ON v.id_produit = pr.id_produit
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success' 
GROUP BY pr.nom_produit
ORDER BY total_vendu DESC;

-- Step 2 : Panier moyen par produit

SELECT pr.nom_produit, ROUND(AVG(v.montant_total),2) as panier_moyen
FROM ventes v
JOIN produits pr ON v.id_produit = pr.id_produit
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success' 
GROUP BY pr.nom_produit
ORDER BY panier_moyen DESC
LIMIT 10;

-- Step 3 : Produits avec faibles ventes

SELECT pr.nom_produit, SUM(v.quantite) as faibles_ventes
FROM ventes v
JOIN produits pr ON v.id_produit = pr.id_produit
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success' 
GROUP BY pr.nom_produit
ORDER BY faibles_ventes ASC
LIMIT 10;

-- PARTIE : Analyse clients

-- Step 1 : Chiffre d'affaires par client

SELECT c.nom, SUM(montant_total) as chiffre_affaires_par_client
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success' 
GROUP BY c.nom
ORDER BY chiffre_affaires_par_client DESC
LIMIT 10;

-- Step 2 : Nombre de vente par ville

SELECT c.ville, COUNT (v.id_vente) as nombre_ventes
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success'
GROUP BY c.ville
ORDER BY nombre_ventes DESC
LIMIT 10;

-- Step 3 : RFM simplifié

-- Clients les plus récents

SELECT c.nom, MAX(v.date_vente) AS dernier_achat
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success'
GROUP BY c.nom
ORDER BY dernier_achat DESC
LIMIT 10;

-- Step 2 : F – Fréquence (clients qui achètent le plus souvent)

-- Clients les plus fréquents

SELECT c.nom, COUNT(v.id_vente) AS nb_achats
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success'
GROUP BY c.nom
ORDER BY nb_achats DESC
LIMIT 10;


-- Step 3 : M – Montant (clients qui dépensent le plus)

-- Clients qui dépensent le plus

SELECT c.nom, SUM(v.montant_total) AS total_depense
FROM ventes v
JOIN clients c ON v.id_client = c.id_client
JOIN paiements p ON v.id_vente = p.id_vente
WHERE p.statut = 'Success'
GROUP BY c.nom
ORDER BY total_depense DESC
LIMIT 10;