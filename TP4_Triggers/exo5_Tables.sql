/*
Création du schéma de base de données
*/
-- Table principale des étudiants
CREATE TABLE ETUDIANT (
   numEtud   INT PRIMARY KEY,
   nom       VARCHAR2(20),
   prenom    VARCHAR2(15),
   datenaiss DATE,
   civilite  VARCHAR2(4),
   numsecu   INT NOT NULL
);
-- Contrainte CHECK sur la civilité (valeurs autorisées)
ALTER TABLE ETUDIANT
   ADD CONSTRAINT CHK_civilite CHECK (civilite IN ('Mr', 'Mme', 'Mlle'));
-- Table des modules de cours
CREATE TABLE MODULE (
   codMod   INT PRIMARY KEY,
   nomMod   VARCHAR2(15),
   effecMax INT DEFAULT 30  -- Effectif maximal par défaut : 30
);
-- Table des examens (1 module peut avoir plusieurs examens)
CREATE TABLE EXAMEN (
   codMod  INT REFERENCES MODULE,
   codExam INT PRIMARY KEY,
   dateExam DATE
);
-- Table d'inscription (relation N:N entre ETUDIANT et MODULE)
CREATE TABLE INSCRIPTION (
   numEtud  INT REFERENCES ETUDIANT,
   codMod   INT REFERENCES MODULE,
   dateInsc DATE DEFAULT SYSDATE,
   PRIMARY KEY (numEtud, codMod)  -- Clé composite : un étudiant ne s'inscrit qu'une fois par module  );
-- Table des prérequis (modules préalables requis)
CREATE TABLE PREREQUIS (
   codMod        INT REFERENCES MODULE,
   codModPrereq  INT PRIMARY KEY,
   noteMin       NUMBER(4,2) NOT NULL  -- Note minimale requise
);
-- Table des résultats aux examens
CREATE TABLE RESULTAT (
   codMod   INT REFERENCES MODULE,
   codExam  INT REFERENCES EXAMEN,
   numEtud  INT REFERENCES ETUDIANT,
   note     NUMBER(4,2) NOT NULL,
   PRIMARY KEY (codMod, codExam, numEtud)  -- Clé composite
);
