DROP TABLE IF EXISTS Eleve CASCADE;
DROP TABLE IF EXISTS Joueur;
DROP TABLE IF EXISTS Agent;
DROP TABLE IF EXISTS Vendeur CASCADE;
DROP TABLE IF EXISTS Client CASCADE;
DROP TABLE IF EXISTS Commande;
DROP TABLE IF EXISTS eleve;
DROP TABLE IF EXISTS matière;
DROP TABLE IF EXISTS Proprietaire CASCADE;
DROP TABLE IF EXISTS Animal CASCADE;
----------------------------------------------
/*
CREATE TABLE Eleve (
nom VARCHAR(255) PRIMARY KEY,
prenom VARCHAR(255) NOT NULL,
naissance DATE,
adresse VARCHAR(255),
cp CHAR(5),
age INT,
email VARCHAR(255),
CHECK(age >= 18),
CHECK(email LIKE '%@%.__')
);

-----------------------------------------------
CREATE TABLE Joueur (
nom VARCHAR(255),
prenom VARCHAR(255),
couleurMaillot VARCHAR(30),
salaire NUMERIC(9, 2),
tel VARCHAR(15)
);

-----------------------------------------------
CREATE TABLE Agent(
agentId INT PRIMARY KEY,
nom VARCHAR(255),
ville VARCHAR(255),
salaire NUMERIC(7, 2),
CHECK(salaire <= 1000)
);

------------------------------------------------
CREATE TABLE Eleve(
eleveid INT PRIMARY KEY,
nom VARCHAR(255) NOT NULL,
prenom VARCHAR(255) NOT NULL,
naissance DATE NOT NULL
);

CREATE TABLE Matière(
matiereid INT PRIMARY KEY,
nom VARCHAR(255) NOT NULL,
eleveid INT,
FOREIGN KEY (eleveid) REFERENCES Eleve
);

------------------------------------------------------
CREATE TABLE Vendeur(
vendeurid INTEGER PRIMARY KEY,
nom VARCHAR(255) NOT NULL,
ville VARCHAR(255),
salaire DECIMAL(10,2)
);

CREATE TABLE Client(
clientid INTEGER PRIMARY KEY,
nom VARCHAR(255),
ville VARCHAR(255),
vendeurid INTEGER,
FOREIGN KEY (vendeurid) REFERENCES vendeur
);

CREATE TABLE Commande(
commandeid INTEGER PRIMARY KEY,
prix DECIMAL(10,2),
vendeurid INTEGER,
clientid INTEGER,
FOREIGN KEY (vendeurid) REFERENCES Vendeur,
FOREIGN KEY (clientid) REFERENCES Client
);
*/
---------------------------------------------------------
CREATE TABLE Proprietaire(
ProId INT PRIMARY KEY,
nom VARCHAR(255),
prenom VARCHAR(255)
);

CREATE TABLE Animal(
AniID INT PRIMARY KEY,
espece VARCHAR(255),
sexe CHAR(1),
naissance DATE,
nom VARCHAR(255),
commentaire TEXT,
ProId INT,
FOREIGN KEY (ProId) REFERENCES Proprietaire
);

INSERT INTO Proprietaire
VALUES
(1, 'NICOLAS', 'Patrice'),
(2, 'DUHEM', 'Aude');

INSERT INTO Animal
VALUES
(1, 'Chien', 'M', '2015-02-01', 'Linux', 'gentil', 1),
(2, 'Chat', NULL, '2020-11-01', 'PilePoil', NULL, 1),
(3, 'Chien', 'F', '2017-04-01', 'Nova', 'Peureuse', 2),
(4, 'Lapin', 'M', '2020-07-01', 'Jeannot', NULL, 2);

SELECT * FROM Animal;

SELECT nom, espece, sexe
FROM Animal
WHERE commentaire IS NULL;

SELECT nom
FROM Animal
WHERE espece = 'Lapin' AND nom <> %i%;