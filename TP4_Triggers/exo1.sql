/*
 employe_insert
Garantir qu'aucun employé ne soit inséré avec un salaire inférieur à 5 000. Si c'est le cas, le salaire est automatiquement corrigé à 5 000 avant l'insertion.
*/
CREATE OR REPLACE TRIGGER employe_insert
   BEFORE INSERT ON EMPLOYEES
   FOR EACH ROW  -- Déclenché pour chaque ligne insérée
BEGIN
   -- Vérification du salaire AVANT l'insertion effective
   IF :NEW.SALARY < 5000 THEN
      -- Correction automatique : modification de :NEW avant l'écriture
      :NEW.SALARY := 5000;
   END IF;
END employe_insert;
/
-- Test : insertion avec salaire de 3000 → sera automatiquement mis à 5000
INSERT INTO employees(employee_id, last_name, email, hire_date, job_id, salary)
VALUES (400, 'Test', 'test@co.com', SYSDATE, 'IT_PROG', 3000);
SELECT employee_id, salary FROM employees WHERE employee_id = 400;
-- Résultat attendu : salary = 5000
