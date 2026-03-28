/*
Insertion et retour du numéro généré
Insère un nouvel employé et retourne son numéro auto-généré par une séquence. Illustre l'utilisation combinée d'une SEQUENCE et d'une fonction.
-- Création de la séquence avant la fonction
*/
CREATE SEQUENCE seq_emp INCREMENT BY 1 START WITH 1;
CREATE OR REPLACE FUNCTION getNumber_afterInsertEmploye (
   nom      VARCHAR,
   mail     VARCHAR,
   date_rec DATE,
   job      VARCHAR
)
RETURN NUMBER
IS
BEGIN
   -- Insertion avec le prochain numéro de séquence
   INSERT INTO employees(employee_id, last_name, email, hire_date, job_id)
   VALUES (seq_emp.NEXTVAL, nom, mail, date_rec, job);
   COMMIT;
   -- Retour du numéro de séquence courant (= celui qui vient d'être inséré)
   RETURN seq_emp.CURRVAL;
END getNumber_afterInsertEmploye;
/
-- Exemple d'appel
VARIABLE nouveau_id NUMBER;
EXECUTE :nouveau_id := getNumber_afterInsertEmploye('Martin','martin@co.com',SYSDATE,'SA_REP');
PRINT nouveau_id;
