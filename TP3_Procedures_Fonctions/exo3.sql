/*
Les N premiers employés : first_n_noms
Affiche les noms des N premiers employés de la table. Si N est supérieur à l'effectif total, affiche tous les employés disponibles.
*/
CREATE OR REPLACE PROCEDURE first_n_noms (n IN INT)
IS
   CURSOR emp_noms IS
      SELECT last_name FROM employees;
   rec_noms  emp_noms%ROWTYPE;
   limit     INT := n;
   nbre_emp  INT;
BEGIN
   -- Vérification : ne pas dépasser l'effectif réel
   SELECT COUNT(*) INTO nbre_emp FROM employees;
   IF nbre_emp < n THEN
      DBMS_OUTPUT.PUT_LINE('Limite réduite à ' || nbre_emp || ' (effectif total)');
      limit := nbre_emp;
   END IF;
   OPEN emp_noms;
   LOOP
      FETCH emp_noms INTO rec_noms;
      -- Sortie si fin des données OU si la limite est atteinte
      EXIT WHEN emp_noms%NOTFOUND OR emp_noms%ROWCOUNT > limit;
      DBMS_OUTPUT.PUT_LINE(emp_noms%ROWCOUNT || '. ' || rec_noms.last_name);
   END LOOP;
   CLOSE emp_noms;
END first_n_noms;
/
-- Afficher les 10 premiers
EXECUTE first_n_noms(10);
