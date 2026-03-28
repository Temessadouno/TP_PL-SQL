--Ces deux triggers empêchent la modification de paramètres critiques (effecMax, noteMin) si des inscriptions en seraient invalidées. Ils utilisent une fonction commune de vérification des inscriptions.
-- Fonction : vérifie si l'inscription d'un étudiant à un module est valide
CREATE OR REPLACE FUNCTION checkInscription (etud NUMBER, mod NUMBER)
RETURN BOOLEAN
IS
   CURSOR C IS
      SELECT r.note, p.noteMin
      FROM   RESULTAT r, PREREQUIS p
      WHERE  r.numEtud    = etud
      AND    r.codMod     = p.codModPrereq
      AND    p.codMod     = mod;
   checkins  BOOLEAN := TRUE;
BEGIN
   FOR rec IN C LOOP
      IF rec.note < rec.noteMin THEN
         checkins := FALSE;
      END IF;
   END LOOP;
   RETURN checkins;
END checkInscription;
/
-- Fonction globale : vérifie TOUTES les inscriptions
CREATE OR REPLACE FUNCTION checkInscriptionAllStudents
RETURN BOOLEAN
IS
   CURSOR C IS SELECT numEtud, codMod FROM INSCRIPTION;
BEGIN
   FOR rec IN C LOOP
      IF NOT checkInscription(rec.numEtud, rec.codMod) THEN
         RETURN FALSE;
      END IF;
   END LOOP;
   RETURN TRUE;
END checkInscriptionAllStudents;
/
-- Trigger B.7 : interdire la modif de noteMin si des inscriptions seraient invalidées
CREATE OR REPLACE TRIGGER check_modif_notemin
   BEFORE UPDATE OF noteMin ON PREREQUIS
BEGIN
   IF NOT checkInscriptionAllStudents THEN
      RAISE_APPLICATION_ERROR(-20009,
         'Impossible de modifier la note minimale : des inscriptions seraient invalidées.');
   END IF;
END;
/
-- Trigger B.8 : interdire la modif de effecMax si des inscriptions seraient invalidées
CREATE OR REPLACE TRIGGER check_modif_effMax
   BEFORE UPDATE OF effecMax ON MODULE
BEGIN
   IF NOT checkInscriptionAllStudents THEN
      RAISE_APPLICATION_ERROR(-20010,
         'Impossible de modifier l''effectif max : des inscriptions seraient invalidées.');
   END IF;
END check_modif_effMax;
/
