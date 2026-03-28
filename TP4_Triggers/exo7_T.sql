--Respect de l'effectif maximal par module
CREATE OR REPLACE TRIGGER maxInscrits
   BEFORE INSERT ON INSCRIPTION
   FOR EACH ROW
DECLARE
   nombreinscrits    MODULE.effecMax%TYPE;
   effectifmaximal   MODULE.effecMax%TYPE;
BEGIN
   -- Comptage du nombre d'étudiants déjà inscrits dans ce module
   SELECT COUNT(*) INTO nombreinscrits
   FROM   INSCRIPTION
   WHERE  codMod = :NEW.codMod
   GROUP BY codMod;
   -- Récupération de l'effectif maximal autorisé
   SELECT effecMax INTO effectifmaximal
   FROM   MODULE
   WHERE  codMod = :NEW.codMod;
   -- Vérification : effectif atteint ?
   IF effectifmaximal = nombreinscrits THEN
      RAISE_APPLICATION_ERROR(-20004,
         'Inscription impossible : effectif maximal atteint pour ce module.');
   END IF;
END maxInscrits;
/
