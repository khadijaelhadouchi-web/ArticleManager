CREATE DATABASE ArticleManager;
CREATE TABLE IF NOT EXISTS categorie (
id int AUTO_INCREMENT PRIMARY KEY  ,
nom varchar(255) UNIQUE,
description varchar(255) 
);
CREATE TABLE IF NOT EXISTS article (
id INT AUTO_INCREMENT PRIMARY KEY  ,
nom varchar(255) UNIQUE ,
description varchar(255) ,
quantiteStock varchar(255),
dataCreation varchar(255) NOT NULL,
idCategorie INT ,
FOREIGN KEY (idCategorie) REFERENCES categorie(id)
);
INSERT INTO categorie (nom, description) 
VALUES
('Informatique', 'Ordinateurs et accessoires informatiques'),
('Telephonie', 'Smartphones et accessoires mobiles'),
('Electromenager', 'Appareils electromenagers'),
('Vetements', 'Vetements pour hommes et femmes'),
('Sport', 'Equipements et accessoires sportifs');
--add a price in table article 
ALTER TABLE article
ADD prix DECIMAL(10,2);
-- add info for 20 articale 
INSERT INTO article (nom,description ,prix, quantiteStock,dataCreation,idCategorie)
VALUES
('Ordinateur HP', 'Ordinateur portable HP Core i5', 6500.00, 10, '2026-12-01', 1),
('Ordinateur Dell', 'Ordinateur portable Dell Core i7', 8500.00, 5, '2026-12-02', 1),
('Clavier Logitech', 'Clavier sans fil Logitech', 250.00, 20, '2026-12-03', 1),
('Souris HP', 'Souris optique HP', 120.00, 0, '2026-12-04', 1),
('Ecran Samsung', 'Ecran 24 pouces Full HD', 1800.00, 8, '2026-12-05', 1),
('iPhone 15', 'Smartphone Apple iPhone 15', 9500.00, 4, '2026-12-01', 2),
('Samsung S24', 'Smartphone Samsung Galaxy S24', 8900.00, 7, '2026-12-02', 2),
('Redmi Note 13', 'Smartphone Xiaomi Redmi Note 13', 2200.00, 15, '2026-12-03', 2),
('Chargeur USB-C', 'Chargeur rapide USB-C', 150.00, 0, '2026-12-04', 2),
('Ecouteurs Bluetooth', 'Ecouteurs sans fil Bluetooth', 350.00, 12, '2026-12-05', 2),
('Refrigerateur LG', 'Refrigerateur grande capacite', 7500.00, 3, '2026-12-01', 3),
('Machine a laver', 'Machine a laver automatique', 5200.00, 6, '2026-12-02', 3),
('Micro-ondes', 'Micro-ondes 25 litres', 1200.00, 9, '2026-12-03', 3),
('Mixeur Moulinex', 'Mixeur electrique', 450.00, 0, '2026-12-04', 3),
('Aspirateur', 'Aspirateur domestique', 1600.00, 5, '2026-12-05', 3),
('T-shirt', 'T-shirt en coton', 100.00, 30, '2026-12-01', 4),
('Jean homme', 'Jean classique pour homme', 250.00, 12, '2026-12-02', 4),
('Veste femme', 'Veste elegante pour femme', 450.00, 0, '2026-12-03', 4),
('Chaussures sport', 'Chaussures de sport', 600.00, 8, '2026-12-04', 4),
('Casquette', 'Casquette en coton', 80.00, 25, '2026-12-05', 4);
--Gestion des categorie (CRUD)
INSERT INTO categorie(nom, description)
VALUES
('Beaute','Produits cosmetiques et soins du corps');
--id=3
SELECT * FROM categorie WHERE id=3;
--
UPDATE categorie
SET nom='NewInformatique', description =' New Ordinateurs et accessoires informatiques'
WHERE id=1

-- delete category
DELETE
FROM categorie
WHERE categorie.id NOT IN (
    SELECT idCategorie FROM article 
);
--2 rows deleted. (Query took 0.0041 seconds.)
--DELETE FROM categorie WHERE categorie.id NOT IN ( SELECT idCategorie FROM article );
-- Gestion des articles (CRUD)
INSERT INTO article (nom,description,prix,quantiteStock,dataCreation,idCategorie)
VALUES
('Chargeur Samsung','Chargeur rapide USB-C 25W',189.99,1,'2026-12-16',2)

SELECT *FROM article WHERE id=14;
--Modifier les informations, le prix, la quantité ou la catégorie d'un article.
UPDATE article
SET prix=400.45,quantiteStock=41,idCategorie=4
WHERE id=1
--Supprimer un article à partir de son identifiant.
DELETE FROM article WHERE id=2;
--Requêtes de consultation des données
--1
SELECT nom ,idCategorie FROM article
--2
SELECT * FROM article WHERE idCategorie=2;
--3
SELECT * FROM article WHERE prix BETWEEN 100 AND 500;
--4
SELECT * FROM article WHERE quantiteStock=0;
--5
SELECT * FROM article WHERE nom LIKE "%HP%";
--6
SELECT * 
FROM article
ORDER BY prix DESC
LIMIT 5;
--7
SELECT categorie.nom,count(article.id)
FROM article
INNER JOIN categorie
ON article.idCategorie =categorie.id
GROUP BY categorie.nom
;
--8
SELECT  categorie.nom,AVG(article.prix)
FROM article
INNER JOIN categorie
ON article.idCategorie =categorie.id
GROUP BY categorie.nom;
--9
SELECT categorie.nom,SUM(article.prix*article.quantiteStock)
FROM article
INNER JOIN categorie
ON article.idCategorie=categorie.id
GROUP BY categorie.nom;
--10
SELECT categorie.nom,COUNT(article.idCategorie)
FROM categorie
INNER JOIN article
ON categorie.id=article.idCategorie
GROUP BY categorie.nom
HAVING COUNT(article.idCategorie)>3




