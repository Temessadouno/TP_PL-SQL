/*
Paramètre OUT : dep_nbremp
Reçoit un numéro de département (IN) et retourne via un paramètre OUT le nombre d'employés du département.
*/
CREATE OR REPLACE PROCEDURE dep_nbremp (numdep IN NUMBER, outnbremp OUT NUMBER)
IS
BEGIN
   -- Comptage des employés du département dans la variable OUT
   SELECT COUNT(*) INTO outnbremp
   FROM   employees
   WHERE  department_id = numdep;
END dep_nbremp;
/
-- Utilisation avec une variable de liaison SQL*Plus
VARIABLE cptemp NUMBER;
EXECUTE dep_nbremp(100, :cptemp);
PRINT cptemp;  -- Affiche la valeur retournée
