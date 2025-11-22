-- 1/ Afficher le liste des noms des focaccias par ordre alphabétique croissant
SELECT nom_focaccia
FROM focaccia
ORDER BY nom_focaccia ASC;
-- Résultat attendu : colonne nom_focaccia avec dans l'ordre alphabétique:
-- Américaine, Emmentalaccia, Gorgonzolaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia et Tradizione
-- Résulat obtenu : idem que le résultat attendu


-- 2/ Afficher le nombre total d'ingrédients
SELECT COUNT(*) FROM ingredient;
-- Résultat attendu : 25 ingrédients
-- Résulat obtenu : colonne "COUNT(*)" avec comme valeur "25"


-- 3/ Afficher le prix moyen des focaccias
SELECT AVG(prix) AS prix_moyen
FROM focaccia;
-- Résultat attendu : 10,375
-- Résulat obtenu : colonne "prix_moyen" avec comme valeur "10,375000"


-- 4/ Afficher la liste des boissons avec leur marque, triée par nom de boisson
SELECT b.nom_boisson, m.nom_marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson ASC;
-- Résultat attendu : colonne "nom_boisson" avec les boissons triées par ordre alphabétique
-- et seconde colonne "nom_marque" avec la marque correspondante à la boisson
-- Résulat obtenu : idem que resulat attendu


-- 5/ Afficher la liste des ingrédients pour la Raclaccia
SELECT i.nom_ingredient
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE f.nom_focaccia = 'Raclaccia';
-- Résultat attendu : colonne "nom_ingredient" avec la liste des ingrédients de la Raclaccia
-- Résulat obtenu : la liste des ingrédients s'est automatiquement rangée dans l'ordre présent dans data.sql :
-- Ail, Base tomate, Champignon, Cresson, Parmesan, Poivre, Raclette


-- 6/ Afficher le nom et le nombre d'ingrédients pour chaque focaccia
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS nb_ingredient
FROM focaccia f
LEFT JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia;
-- Résultat attendu : colonne "nom_focccia" avec la liste de toutes les focaccias
-- et une seconde colonne "nb_ingredient" avec le nombre d'ingrédient contenu dans chacune des focaccia.
-- et seconde colonne "nom_marque" avec la marque correspondante à la boisson
-- Résulat obtenu : idem que resulat attendu


-- 7/ Afficher le nom de la focaccia qui a le plus d'ingrédients
SELECT f.nom_focaccia
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia
ORDER BY COUNT(fi.id_focaccia) DESC
LIMIT 1;
-- Résultat attendu : colonne "nom_focaccia" avec "Paysanne"
-- Résulat obtenu : idem que resulat attendu


-- 8/ Afficher la liste des focaccias qui contiennent de l'ail
SELECT f.nom_focaccia
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
WHERE fi.id_ingredient = 1; -- L'ail correspond à l'ID 1
-- Résultat attendu : colonne "nom_focaccia" avec : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne
-- Résulat obtenu : idem que resulat attendu


-- 9/ Afficher la liste des ingrédients inutilisés
SELECT i.nom_ingredient
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_ingredient IS NULL;
-- Résultat attendu : colonne "nom_ingredient" avec les ingrédients non utilisés
-- Résulat obtenu : colonne "nom_ingredient" avec : Salami et Tomate cerise


-- 10/ Afficher la liste des focaccia qui n'ont pas de champignons
SELECT f.nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT id_focaccia
    FROM focaccia_ingredient
    WHERE id_ingredient = 7 -- Les champignons correspondent à l'ID 7
);
-- Résultat attendu : colonne "nom_focaccia" avec : Américaine et Hawaienne
-- Résulat obtenu : idem que resulat attendu.

