--Création d'examen conditionnée aux inscriptions
-- Un examen ne peut être créé que si au moins un étudiant est inscrit au module
CREATE OR REPLACE TRIGGER CREATE_EXAMEN
   BEFORE INSERT ON EXAMEN
   FOR EACH ROW
DECLARE
   nombreEtud  MODULE.effecMax%TYPE;
BEGIN
   SELECT COUNT(*) INTO nombreEtud
   FROM   INSCRIPTION
   WHERE  codMod = :NEW.codMod
   GROUP BY codMod;
   IF nombreEtud = 0 THEN
      RAISE_APPLICATION_ERROR(-20005,
         'Aucun inscrit pour ce module : impossible de créer un examen.');
   END IF;
END CREATE_EXAMEN;
/
