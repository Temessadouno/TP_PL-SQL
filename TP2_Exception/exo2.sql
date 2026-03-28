/*
Énoncé
Améliorer le bloc précédent : si l'utilisateur ne saisit pas de numéro d'employé (saisie vide), déclencher une exception personnalisée qui affiche un message clair.
Solution
*/
ACCEPT num PROMPT 'Entrer le numéro de l''employé (vide pour tester) : '
DECLARE
   -- Variable de réception de la saisie (en VARCHAR pour tester le vide)
   emp_num      VARCHAR2(10);
   emp_prenom   employees.first_name%TYPE;
   emp_nom      employees.last_name%TYPE;
   emp_salaire  employees.salary%TYPE;
   emp_nomdep   departments.department_name%TYPE;
   -- Déclaration de l'exception personnalisée
   ID_EMPTY  EXCEPTION;
BEGIN
   emp_num := '&num';
   -- Vérification : la saisie est-elle vide ?
   IF emp_num IS NULL THEN
      RAISE ID_EMPTY;  -- Levée manuelle de l'exception
   ELSE
      SELECT e.first_name, e.last_name, e.salary, d.department_name
      INTO   emp_prenom, emp_nom, emp_salaire, emp_nomdep
      FROM   employees e
      JOIN   departments d ON e.department_id = d.department_id
      WHERE  e.employee_id = emp_num;
      DBMS_OUTPUT.PUT_LINE('Prénom      : ' || emp_prenom);
      DBMS_OUTPUT.PUT_LINE('Nom         : ' || emp_nom);
      DBMS_OUTPUT.PUT_LINE('Salaire     : ' || emp_salaire);
      DBMS_OUTPUT.PUT_LINE('Département : ' || emp_nomdep);
   END IF;
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Employé introuvable en base de données.');
   WHEN ID_EMPTY THEN
      -- Capture de l'exception personnalisée
      DBMS_OUTPUT.PUT_LINE('ERREUR : Vous devez saisir un numéro d''employé.');
END;  
 /
