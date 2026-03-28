/*
checkSalary
Contrôler que le salaire d'un employé (à l'insertion ou à la modification) est compris dans la fourchette MIN_SALARY / MAX_SALARY définie dans la table JOBS, sauf pour le président (AD_PRES).
*/
CREATE OR REPLACE TRIGGER checkSalary
   BEFORE INSERT OR UPDATE OF SALARY ON EMPLOYEES
   FOR EACH ROW
DECLARE
   salaire_min  JOBS.MIN_SALARY%TYPE;
   salaire_max  JOBS.MAX_SALARY%TYPE;
BEGIN
   -- Exclusion du président (pas de contrainte de fourchette)
   IF :NEW.JOB_ID != 'AD_PRES' THEN
      -- Récupération de la fourchette pour le poste de l'employé
      SELECT MIN_SALARY, MAX_SALARY
      INTO   salaire_min, salaire_max
      FROM   JOBS
      WHERE  JOB_ID = :NEW.JOB_ID;
      -- BETWEEN = opérateur d'inclusion dans un intervalle
      IF :NEW.SALARY NOT BETWEEN salaire_min AND salaire_max THEN
         RAISE_APPLICATION_ERROR(-20002,
         'Erreur : le salaire ne correspond pas à la fourchette du poste.');
      END IF;
   END IF;
END checkSalary;
/
