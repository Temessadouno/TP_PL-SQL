/*
archiver_histo_maj_employees
Tracer toutes les opérations DML (INSERT, UPDATE, DELETE) sur la table EMPLOYEES dans une table d'historique. Utilise les prédicats INSERTING, UPDATING, DELETING pour identifier l'opération.
*/
-- Création préalable de la table d'historique et de la séquence
CREATE TABLE History (
   id              INT PRIMARY KEY,
   employee_id     NUMBER(6),
   operation_date  DATE,
   operation_type  VARCHAR2(15)
);
CREATE SEQUENCE seq_histo INCREMENT BY 1 START WITH 1;
-- Trigger AFTER : l'historique est enregistré APRÈS l'opération réussie
CREATE OR REPLACE TRIGGER archiver_histo_maj_employees
   AFTER INSERT OR UPDATE OR DELETE ON EMPLOYEES
   FOR EACH ROW
BEGIN
   IF INSERTING THEN
      -- :NEW disponible lors d'une insertion
      INSERT INTO History VALUES (seq_histo.NEXTVAL, :NEW.employee_id, SYSDATE, 'insertion');
   ELSIF UPDATING THEN
      -- :NEW contient les nouvelles valeurs lors d'une mise à jour
      INSERT INTO History VALUES (seq_histo.NEXTVAL, :NEW.employee_id, SYSDATE, 'modification');
   ELSE  -- DELETING
      -- :OLD contient les valeurs AVANT suppression
      INSERT INTO History VALUES (seq_histo.NEXTVAL, :OLD.employee_id, SYSDATE, 'suppression');
   END IF;
END archiver_histo_maj_employees;
/
