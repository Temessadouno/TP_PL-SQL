-- Saisie du numéro de l'employé (SQL*Plus)
/*
Utiliser une variable de même type que les enregistrements de la table employees pour afficher puis modifier le salaire et l'email d'un employé dont le matricule est saisi par l'utilisateur. Le nouveau salaire doit être supérieur à 5 000.
*/
ACCEPT p_num PROMPT 'Entrez le numéro matricule de l''employé : '
DECLARE
   -- Déclaration d'une variable calquée sur une ligne de la table employees
   emp  employees%ROWTYPE;
BEGIN
   -- Récupération des informations complètes de l'employé
   SELECT * INTO emp
   FROM   employees
   WHERE  employee_id = &p_num;
   -- Affichage des données récupérées
   DBMS_OUTPUT.PUT_LINE('--- Informations de l''employé ---');
   DBMS_OUTPUT.PUT_LINE('Matricule  : ' || emp.employee_id);
   DBMS_OUTPUT.PUT_LINE('Prénom     : ' || emp.first_name);
   DBMS_OUTPUT.PUT_LINE('Nom        : ' || emp.last_name);
   DBMS_OUTPUT.PUT_LINE('Salaire    : ' || emp.salary);
   DBMS_OUTPUT.PUT_LINE('Email      : ' || emp.email);
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Aucun employé trouvé avec ce matricule.');
END;
/

/*

--Modification avec vérification du salaire
ACCEPT p_num    PROMPT 'Matricule de l''employé à modifier : '
ACCEPT p_sal    PROMPT 'Nouveau salaire                    : '
ACCEPT p_email  PROMPT 'Nouvel email                       : '
DECLARE
   emp  employees%ROWTYPE;
BEGIN
   SELECT * INTO emp
   FROM   employees
   WHERE  employee_id = &p_num;
   -- Vérification de la règle métier : salaire minimum 5000
   IF &p_sal <= 5000 THEN
      DBMS_OUTPUT.PUT_LINE('ERREUR : Le nouveau salaire doit être supérieur à 5 000.');
   ELSE
      UPDATE employees
      SET    salary = &p_sal,
             email  = '&p_email'
      WHERE  employee_id = &p_num;
      COMMIT;
      DBMS_OUTPUT.PUT_LINE('Employé mis à jour avec succès.');
   END IF;
EXCEPTION
   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Employé introuvable.');
END;
/

*/
