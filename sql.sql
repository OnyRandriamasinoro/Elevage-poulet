CREATE DATABASE Akoufre;
GO
USE Akoufre;

-- Table des races
CREATE TABLE Race (
    ID_Race INT IDENTITY PRIMARY KEY,
    Nom_Race VARCHAR(50) NOT NULL,
    Poids_initial INT,
    Prix_Vente_Gramme DECIMAL(10,4),
    prix_nourriture_par_gramme DECIMAL(10,2)
);

-- Table de croissance et nourriture (ton tableau S0, S1...)
CREATE TABLE Croissance (
    ID_Croissance INT IDENTITY PRIMARY KEY,
    ID_Race INT FOREIGN KEY REFERENCES Race(ID_Race),
    Semaine INT,
    Gain_poids DECIMAL(10,2),
    Nourriture_necessaire DECIMAL(10,2),
    Prix_Aliment_Gramme DECIMAL(10,4)
);

CREATE TABLE Lot (
    ID_Lot INT IDENTITY PRIMARY KEY,
    ID_Race INT,
    nombre_initial INT,
    date_entree DATE,
    prix_achat_total DECIMAL(10,2),
    Est_Eclos_Interne BIT DEFAULT 0,
    FOREIGN KEY (ID_Race) REFERENCES Race(ID_Race)
);

CREATE TABLE Suivi (
    ID_Suivi INT IDENTITY PRIMARY KEY,
    ID_Lot INT NOT NULL,
    Date_Jour DATE NOT NULL DEFAULT GETDATE(),
    Nb_Morts INT DEFAULT 0,
    Nb_Oeufs INT DEFAULT 0,
    CONSTRAINT FK_Suivi FOREIGN KEY (ID_Lot) REFERENCES Lot(ID_Lot)
);

ALTER TABLE Race
ADD Duree_Incubation INT,
    Taux_Eclosion DECIMAL(5,2);

ALTER TABLE Race ADD Capacite_Pondaison INT DEFAULT 0;

ALTER TABLE Race ADD Prix_Vente_Oeuf DECIMAL(18, 2) DEFAULT 0;

ALTER TABLE Race ADD Taux_Femelle DECIMAL(18, 2) DEFAULT 0;






INSERT INTO Croissance (ID_Race, Semaine, Gain_poids, Nourriture_necessaire, Prix_Aliment_Gramme)
VALUES 
(1, 1, 20.0, 75.0, 5.0),
(1, 2, 25.0, 80.0, 5.0),
(1, 3, 30.0, 100.0, 5.0), -- Le prix peut changer selon la qualité de l'aliment
(1, 4, 40.0, 150.0, 5.0),
(1, 5, 80.0, 170.0, 5.0),
(1, 6, 85.0, 190.0, 5.0),
(1, 7, 100.0, 200.0, 5.0),
(1, 8, 100.0, 250.0, 5.0),
(1, 9, 90.0, 270.0, 5.0),
(1, 10, 140.0, 290.0, 5.0),
(1, 11, 200.0, 300.0, 5.0),
(1, 12, 220.0, 390.0, 5.0),
(1, 13, 265.0, 350.0, 5.0),
(1, 14, 285.0, 300.0, 5.0);
-- (1, 15, 300.0, 450.0, 5.0),
-- (1, 15, 300.0, 450.0, 5.0),


-- 1. Supprimer les suivis quotidiens (dépendent des lots)
DELETE FROM Suivi;

-- 2. Supprimer les lots (dépendent des races)
DELETE FROM Lot;

-- 3. Supprimer les courbes de croissance (dépendent des races)
DELETE FROM Croissance;

-- 4. Supprimer les races
DELETE FROM Race;

-- Facultatif : Remettre les compteurs (ID) à zéro
DBCC CHECKIDENT ('Suivi', RESEED, 0);
DBCC CHECKIDENT ('Lot', RESEED, 0);
DBCC CHECKIDENT ('Croissance', RESEED, 0);
DBCC CHECKIDENT ('Race', RESEED, 0);

-- pourcentage lah 45
-- pourcentage vavy 55

-- prix de vente lahy 20/g
-- prix de vente vavy 15/g

ALTER TABLE Race ADD Prix_Vente_lahy DECIMAL(18, 2) DEFAULT 0;
ALTER TABLE Race ADD Prix_Vente_vavy DECIMAL(18, 2) DEFAULT 0;