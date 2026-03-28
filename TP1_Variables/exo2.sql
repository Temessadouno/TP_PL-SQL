/*
Reprendre l'exercice précédent (affichage et modification d'un employé) en déclarant un type RECORD personnalisé au lieu de %ROWTYPE.
*/

DECLARE
   -- Déclaration d'un type RECORD personnalisé
   TYPE t_employe IS RECORD (
      matricule  employees.employee_id%TYPE,
      prenom     employees.first_name%TYPE,
      nom        employees.last_name%TYPE,
      salaire    employees.salary%TYPE,
      email      employees.email%TYPE
   );
   -- Déclaration d'une variable de ce type
   emp  t_employe;
BEGIN
   SELECT employee_id, first_name, last_name, salary, email
   INTO   emp.matricule, emp.prenom, emp.nom, emp.salaire, emp.email
   FROM   employees
   WHERE  employee_id = &p_num;
   DBMS_OUTPUT.PUT_LINE('Prénom  : ' || emp.prenom);
   DBMS_OUTPUT.PUT_LINE('Nom     : ' || emp.nom);
   DBMS_OUTPUT.PUT_LINE('Salaire : ' || emp.salaire);
   DBMS_OUTPUT.PUT_LINE('Email   : ' || emp.email);
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Employé introuvable.');
END;
/
