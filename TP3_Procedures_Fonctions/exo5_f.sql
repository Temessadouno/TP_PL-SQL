/*
Salaire maximum par poste : max_sal_job
Reçoit un identifiant de poste (JOB_ID) et retourne le salaire maximum parmi les employés de ce poste.
*/
CREATE OR REPLACE FUNCTION max_sal_job (job VARCHAR)
RETURN NUMBER
IS
   -- Curseur sur les salaires du poste donné
   CURSOR C IS
      SELECT salary FROM employees WHERE job_id = job;
   salairemax  NUMBER := 0;
BEGIN
   -- Parcours de tous les salaires pour trouver le maximum
   FOR rec IN C LOOP
      IF rec.salary > salairemax THEN
         salairemax := rec.salary;
      END IF;
   END LOOP;
   RETURN salairemax;
END max_sal_job;
/
-- Exécution et affichage via variable de liaison
VARIABLE max_sal NUMBER;
EXECUTE :max_sal := max_sal_job('SA_MAN');
PRINT max_sal;
