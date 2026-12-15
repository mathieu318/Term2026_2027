DROP TABLE IF EXISTS Eleve;
DROP TABLE IF EXISTS Joueur;
DROP TABLE IF EXISTS Agent;
----------------------------------------------
CREATE TABLE Eleve (
nom VARCHAR(255) PRIMARY KEY,
prenom VARCHAR(255) NOT NULL,
naissance DATE,
adresse VARCHAR(255),
cp CHAR(5),
age INT,
email VARCHAR(20),
CHECK(age >= 18)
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
salaire NUMERIC(7, 2)
);