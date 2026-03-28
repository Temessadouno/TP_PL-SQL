/*
Énoncé
Afficher les informations complètes d'un employé (prénom, nom, salaire, département) à partir de son numéro. Gérer le cas où l'employé n'existe pas.
Solution
*/
ACCEPT num PROMPT 'Entrer le numéro de l''employé : '
DECLARE
   -- Déclaration des variables avec ancrage au type des colonnes (%TYPE)
   emp_prenom   employees.first_name%TYPE;
   emp_nom      employees.last_name%TYPE;
   emp_salaire  employees.salary%TYPE;
   emp_nomdep   departments.department_name%TYPE;
BEGIN
   -- Jointure pour récupérer aussi le nom du département
   SELECT e.first_name, e.last_name, e.salary, d.department_name
   INTO   emp_prenom, emp_nom, emp_salaire, emp_nomdep
   FROM   employees e
   JOIN   departments d ON e.department_id = d.department_id
   WHERE  e.employee_id = &num;
   DBMS_OUTPUT.PUT_LINE('Données de l''employé #' || &num || ' :');
   DBMS_OUTPUT.PUT_LINE('  Prénom      : ' || emp_prenom);
   DBMS_OUTPUT.PUT_LINE('  Nom         : ' || emp_nom);
   DBMS_OUTPUT.PUT_LINE('  Salaire     : ' || emp_salaire);
   DBMS_OUTPUT.PUT_LINE('  Département : ' || emp_nomdep);
EXCEPTION
   -- Gestion de l'absence de résultat
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Aucun employé trouvé avec le numéro ' || &num);
END;
/
