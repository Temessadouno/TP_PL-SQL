/*
employe_embauche
Empêcher l'insertion d'un employé avec une date d'embauche postérieure à la date du jour. Si la date est invalide, Oracle lève une erreur applicative personnalisée.
*/
CREATE OR REPLACE TRIGGER employe_embauche
   BEFORE INSERT ON EMPLOYEES
   FOR EACH ROW
BEGIN
   -- SYSDATE = date et heure actuelles du serveur Oracle
   IF :NEW.HIRE_DATE > SYSDATE THEN
      -- raise_application_error : lève une erreur entre -20000 et -20999
      RAISE_APPLICATION_ERROR(-20001,
         'La date d''embauche est supérieure à la date système.');
   END IF;
END employe_embauche;
/
-- Test avec une date future (provoquera l'erreur)
INSERT INTO employees(employee_id, last_name, email, hire_date, job_id, salary)
VALUES (337, 'toto', 'toto@gmail.com', '01-APR-2030', 'SA_MAN', 3000);
-- Message Oracle retourné :
-- ORA-20001: La date d'embauche est supérieure à la date système
-- ORA-06512: at 'HR.EMPLOYE_EMBAUCHE', line 3
