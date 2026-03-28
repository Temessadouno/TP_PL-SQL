/*
Suppression d'un employé : supprimer_employe
Cette procédure reçoit un numéro d'employé et le supprime de la table. Elle informe si aucun employé ne correspond.
*/
CREATE OR REPLACE PROCEDURE supprimer_employe (num IN NUMBER)
IS
BEGIN
   DELETE FROM employees
   WHERE  employee_id = num;
   COMMIT;
   -- SQL%NOTFOUND : TRUE si aucune ligne n'a été supprimée
   IF SQL%NOTFOUND THEN
      DBMS_OUTPUT.PUT_LINE('Aucun employé avec ce numéro dans la base.');
   ELSE
      DBMS_OUTPUT.PUT_LINE('Employé ' || num || ' supprimé avec succès.');
   END IF;
END supprimer_employe;
/
-- Exécution de la procédure
EXECUTE supprimer_employe(101);
-- Vérification
SELECT * FROM employees WHERE employee_id = 101;
