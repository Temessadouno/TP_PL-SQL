/*
Nombre d'employés par département : dep_nbremp1
Reçoit un numéro de département et retourne le nombre d'employés via RETURN (contrairement à la procédure avec paramètre OUT).
*/
CREATE OR REPLACE FUNCTION dep_nbremp1 (numdep VARCHAR)
RETURN NUMBER
IS
   compteur  INTEGER := 0;
BEGIN
   -- Comptage itératif via curseur implicite dans la boucle FOR
   FOR rec IN (SELECT * FROM employees WHERE department_id = numdep) LOOP
      compteur := compteur + 1;
   END LOOP;
   RETURN compteur;
END dep_nbremp1;
/
VARIABLE cptemp NUMBER;
EXECUTE :cptemp := dep_nbremp1(90);
PRINT cptemp;
