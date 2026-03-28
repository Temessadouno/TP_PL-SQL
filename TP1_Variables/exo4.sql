-- Curseur avec paramètre numdep
-- Saisie du numéro de département de référence
ACCEPT num PROMPT 'Entrer le numéro de département de référence : '
DECLARE
   -- Le curseur prend un paramètre de type NUMBER
   CURSOR C (numdep NUMBER) IS
      SELECT D.department_id,
             D.department_name,
             D.manager_id,
             D.location_id,
             E.massesal,
             E.nbremp
      FROM   departments D,
             ( SELECT department_id,
                      AVG(salary)        AS massesal,
                      COUNT(employee_id) AS nbremp
               FROM   employees
               GROUP BY department_id ) E
      WHERE  D.department_id = E.department_id
      -- Utilisation du paramètre dans le filtre
      AND    E.nbremp = ( SELECT COUNT(employee_id)
                          FROM   employees
                          WHERE  department_id = numdep );
BEGIN
   -- Passage du paramètre lors de l'appel dans la boucle FOR
   FOR rec IN C(&num) LOOP
      DBMS_OUTPUT.PUT_LINE(
         'Num: '     || rec.department_id   ||
         ' | Nom: '  || rec.department_name ||
         ' | Masse salariale: ' || ROUND(rec.massesal, 2)
      );
   END LOOP;
END;
/
