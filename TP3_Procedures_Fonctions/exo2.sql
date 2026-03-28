/*
Modification de commission : Comm_employe
Reçoit le numéro de l'employé et un taux d'augmentation. Vérifie si la commission existe, puis l'augmente.
*/

CREATE OR REPLACE PROCEDURE Comm_employe (num IN NUMBER, txcom IN NUMBER)
IS
   comm  NUMBER(6,2);
BEGIN
   -- Calcul de la commission actuelle (salaire × taux de commission)
   SELECT salary * commission_pct
   INTO   comm
   FROM   employees
   WHERE  employee_id = num;
   IF comm IS NULL THEN
      DBMS_OUTPUT.PUT_LINE('Cet employé n''a pas de commission.');
   ELSE
      DBMS_OUTPUT.PUT_LINE('Commission initiale : ' || comm);
      -- Application du taux d'augmentation
      UPDATE employees
      SET    commission_pct = commission_pct * txcom
      WHERE  employee_id = num;
      DBMS_OUTPUT.PUT_LINE('Nouvelle commission : ' || ROUND(comm * txcom, 2));
   END IF;
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Aucun employé avec le numéro ' || num);
END Comm_employe;
/
-- Exemples d'exécution
EXECUTE Comm_employe(101, 1.1);  -- Augmentation de 10%
EXECUTE Comm_employe(102, 1.2);  -- Augmentation de 20%
