--Création d'une vue Vue_Resultats contenant le nom et la moyenne de chaque étudiant, déclenchée automatiquement après l'insertion d'un résultat. Deux fonctions auxiliaires vérifient que tous les étudiants ont passé tous leurs examens.
-- Fonction 1 : vérifie qu'un étudiant a passé tous ses examens
CREATE OR REPLACE FUNCTION checkpassexamen (etud NUMBER)
RETURN BOOLEAN
IS
   Nbre  NUMBER;
BEGIN
   -- Compte les modules inscrits SANS résultat d'examen
   SELECT COUNT(codMod) INTO Nbre
   FROM   INSCRIPTION
   WHERE  numEtud = etud
   AND    codMod NOT IN (
      SELECT codMod FROM RESULTAT WHERE numEtud = etud
   );
   RETURN (Nbre = 0);  -- TRUE si tous les examens ont été passés
END checkpassexamen;
/
-- Fonction 2 : vérifie que TOUS les étudiants ont passé leurs examens
CREATE OR REPLACE FUNCTION checkpassexamenAllStudents
RETURN BOOLEAN
IS
   CURSOR C IS SELECT numEtud FROM INSCRIPTION;
BEGIN
   FOR rec IN C LOOP
      IF NOT checkpassexamen(rec.numEtud) THEN
         RETURN FALSE;
      END IF;
   END LOOP;
   RETURN TRUE;
END checkpassexamenAllStudents;
/
-- Procédure de création dynamique de la vue
CREATE OR REPLACE PROCEDURE createView
IS
   Req  VARCHAR2(255);
BEGIN
   Req := 'CREATE OR REPLACE VIEW Vue_Resultats AS ' ||
          'SELECT nom, AVG(note) AS moyenne ' ||
          'FROM ETUDIANT E, RESULTAT R ' ||
          'WHERE E.numEtud = R.numEtud ' ||
          'GROUP BY nom';
   EXECUTE IMMEDIATE Req;
END createView;
/
-- Trigger AFTER INSERT sur RESULTAT : crée la vue si tous ont passé leurs examens
CREATE OR REPLACE TRIGGER createView_Results
   AFTER INSERT ON RESULTAT
BEGIN
   IF checkpassexamenAllStudents THEN
      createView;
   END IF;
END createView_Results;
/
