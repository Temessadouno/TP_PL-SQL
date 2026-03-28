--Date d'inscription antérieure à la date d'examen
-- La date d'inscription doit être AVANT la date de l'examen du module
CREATE OR REPLACE TRIGGER dateexam_greather_dateinscri
   BEFORE INSERT ON INSCRIPTION
   FOR EACH ROW
DECLARE
   dateExamen  EXAMEN.dateExam%TYPE;
BEGIN
   SELECT dateExam INTO dateExamen
   FROM   EXAMEN
   WHERE  codMod = :NEW.codMod;
   IF :NEW.dateInsc > dateExamen THEN
      RAISE_APPLICATION_ERROR(-20006,
         'L''inscription est postérieure à la date d''examen : inscription refusée.');
   END IF;
END dateexam_greather_dateinscri;
/
