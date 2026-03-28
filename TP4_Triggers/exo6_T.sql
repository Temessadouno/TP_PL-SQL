--Interdire la modification de la note minimale
-- Toute tentative de modification de noteMin dans PREREQUIS est bloquée
CREATE OR REPLACE TRIGGER Prerequis_Nomodify_Notemin
   BEFORE UPDATE OF noteMin ON PREREQUIS
BEGIN
   -- Pas de FOR EACH ROW : trigger de niveau instruction
   RAISE_APPLICATION_ERROR(-20003,
      'Impossible de modifier la note min d''un prérequis.');
END Prerequis_Nomodify_Notemin;
/
