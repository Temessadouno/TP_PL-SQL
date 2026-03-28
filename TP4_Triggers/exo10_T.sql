/*
Validation des prérequis à l'inscription
Un étudiant ne peut s'inscrire à un module que s'il a obtenu la note minimale requise dans tous les modules prérequis.
*/
CREATE OR REPLACE TRIGGER newinscription
   BEFORE INSERT ON INSCRIPTION
   FOR EACH ROW
DECLARE
   -- Curseur sur les notes de l'étudiant dans les modules prérequis
   CURSOR Cur_notes IS
      SELECT r.note, p.noteMin
      FROM   RESULTAT r, PREREQUIS p
      WHERE  r.numEtud    = :NEW.numEtud
      AND    r.codMod     = p.codModPrereq
      AND    p.codMod     = :NEW.codMod;
BEGIN
   FOR rec_notes IN Cur_notes LOOP
      IF rec_notes.note < rec_notes.noteMin THEN
         RAISE_APPLICATION_ERROR(-20007,
            'L''étudiant n''a pas validé tous les modules prérequis.');
      END IF;
   END LOOP;
END newinscription;
/
