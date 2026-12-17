ArticleManager

Conception et développement de la gestion des données d'une application Web.

Auteure : Khadija ELHADOUCHI
SGBD : MySQL
Type de travail : individuel

1. Contexte du projet

Une entreprise spécialisée dans la vente de produits gère son catalogue d'articles dans des fichiers Excel, ce qui provoque des doublons, des erreurs de saisie et des difficultés de consultation.

Ce projet centralise ces informations dans une base de données relationnelle qui pourra être exploitée plus tard par une application web de gestion commerciale.

2. Contenu du dépôt
ArticleManager/
├── MCD.drawio           # Modèle Conceptuel de Données
├── ERD.drawio           # Diagramme entité-relation
├── ArticleManager.sql   # Création des tables, données, CRUD et requêtes
└── README.md            # Documentation du projet
3. Règles de gestion
Un article appartient obligatoirement à une seule catégorie.
Une catégorie peut contenir zéro ou plusieurs articles.
Chaque catégorie possède un nom unique.
Les prix et les quantités ne doivent pas être négatifs.
Une catégorie contenant des articles ne doit pas être supprimée.
4. Modélisation
4.1 MCD (Modèle Conceptuel de Données)
Entité	Attributs
Article	id, référence unique, nom, description, prix, quantité en stock, date de création
Categorie	id, nom, description

Association : contenir

Article (1,1) ——— contenir ——— (0,N) Categorie
Un article est lié à une et une seule catégorie : cardinalité 1,1.
Une catégorie contient zéro ou plusieurs articles : cardinalité 0,N.
4.2 Diagramme ERD
Article		Catégorie
PK id		PK id
FK idCategorie		nom
nom		description
description		
prix		
quantité en stock		
date de création		

Relation : une Catégorie (1) est associée à plusieurs Articles (N), via la clé étrangère idCategorie de la table Article.

4.3 MLD (Modèle Logique de Données)
categorie (#id, nom, description)
article   (#id, nom, description, prix, quantiteStock, dataCreation, *idCategorie)

# = clé primaire, * = clé étrangère vers categorie(id).

5. Structure de la base de données
Table categorie
Colonne	Type	Contraintes
id	INT	PRIMARY KEY, AUTO_INCREMENT
nom	VARCHAR(255)	UNIQUE
description	VARCHAR(255)	
Table article
Colonne	Type	Contraintes
id	INT	PRIMARY KEY, AUTO_INCREMENT
nom	VARCHAR(255)	UNIQUE
description	VARCHAR(255)	
prix	DECIMAL(10,2)	ajouté avec ALTER TABLE
quantiteStock	VARCHAR(255)	
dataCreation	VARCHAR(255)	NOT NULL
idCategorie	INT	FOREIGN KEY → categorie(id)
6. Jeu de données
5 catégories : Informatique, Telephonie, Electromenager, Vetements, Sport.
20 articles avec des prix et des quantités variés (de 80 DH à 9 500 DH).
Des articles en rupture de stock (quantiteStock = 0) : Souris HP, Chargeur USB-C, Mixeur Moulinex, Veste femme.
Une catégorie sans article (Sport) pour tester les catégories vides.
7. Opérations CRUD
Catégories
Opération	Description
Create	Ajout de la catégorie « Beaute »
Read	SELECT * FROM categorie WHERE id = 3;
Update	Modification du nom et de la description de la catégorie id = 1
Delete	Suppression des catégories qui ne contiennent aucun article (NOT IN (SELECT idCategorie FROM article))
Articles
Opération	Description
Create	Ajout de « Chargeur Samsung » dans la catégorie Telephonie
Read	SELECT * FROM article WHERE id = 14;
Update	Modification du prix, de la quantité et de la catégorie de l'article id = 1
Delete	DELETE FROM article WHERE id = 2;
8. Les 10 requêtes de consultation
N°	Besoin	Techniques utilisées
1	Afficher les articles avec leur catégorie	SELECT sur nom, idCategorie
2	Articles d'une catégorie donnée	WHERE idCategorie = 2
3	Articles entre 100 et 500 DH	BETWEEN 100 AND 500
4	Articles en rupture de stock	WHERE quantiteStock = 0
5	Articles dont le nom contient un mot-clé	LIKE "%HP%"
6	Les 5 articles les plus chers	ORDER BY prix DESC LIMIT 5
7	Nombre d'articles par catégorie	COUNT, INNER JOIN, GROUP BY
8	Prix moyen par catégorie	AVG, INNER JOIN, GROUP BY
9	Valeur totale du stock par catégorie	SUM(prix * quantiteStock), GROUP BY
10	Catégories de plus de 3 articles	HAVING COUNT(...) > 3
9. Exécution du projet
Installer MySQL (ou utiliser XAMPP / WAMP avec phpMyAdmin).
Importer ou exécuter le fichier ArticleManager.sql :
bash
mysql -u root -p < ArticleManager.sql
Sélectionner la base : USE ArticleManager;
Exécuter les requêtes section par section pour vérifier les résultats.
10. Compétences travaillées
Analyse de besoin et modélisation (MCD, ERD, MLD)
Création de base de données MySQL
Clés primaires, clés étrangères et contrainte d'unicité
Manipulation de données (CRUD)
Requêtes : jointures, agrégation, regroupement, filtres, tris

Projet réalisé dans le cadre du brief « ArticleManager » — décembre 2026.