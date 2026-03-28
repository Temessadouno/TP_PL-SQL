/*
Énoncé
Afficher les informations (numéro, nom, manager, ville, masse salariale) de tous les départements qui comptabilisent le même nombre d'employés que le département n°30. Utiliser un curseur explicite avec une boucle LOOP simple.
Solution — Curseur explicite avec boucle LOOP
*/

DECLARE
   -- Déclaration du curseur : jointure departments + sous-requête d'agrégation
   CURSOR C IS
      SELECT D.department_id,
             D.department_name,
             D.manager_id,
             D.location_id,
             E.massesal,
             E.nbremp
      FROM   departments D,
             -- Sous-requête calculant la masse salariale et l'effectif par département
             ( SELECT department_id,
                      AVG(salary)        AS massesal,
                      COUNT(employee_id) AS nbremp
               FROM   employees
               GROUP BY department_id ) E
      WHERE  D.department_id = E.department_id
      -- Filtre : même effectif que le département 30
      AND    E.nbremp = ( SELECT COUNT(employee_id)
                          FROM   employees
                          WHERE  department_id = 30 );
   -- Variable de réception (même structure que le curseur)
   rec  C%ROWTYPE;
BEGIN
   OPEN C;  -- Exécution de la requête
   LOOP
      FETCH C INTO rec;  -- Lecture de la ligne suivante
      EXIT WHEN C%NOTFOUND;  -- Sortie si plus de lignes
      DBMS_OUTPUT.PUT_LINE(
         'Num: '    || rec.department_id   ||
         ' | Nom: ' || rec.department_name ||
         ' | Chef: '|| rec.manager_id      ||
         ' | Ville: '|| rec.location_id    ||
         ' | Masse salariale: ' || ROUND(rec.massesal, 2)
      );
   END LOOP;
   CLOSE C;  -- Libération des ressources
END;
/


/*

Réécriture avec boucle FOR
DECLARE
   -- Même déclaration de curseur que l'exercice précédent
   CURSOR C IS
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
      AND    E.nbremp = ( SELECT COUNT(employee_id)
                          FROM   employees
                          WHERE  department_id = 30 );
BEGIN
   -- La boucle FOR gère automatiquement OPEN, FETCH et CLOSE
   -- 'rec' est implicitement déclaré comme C%ROWTYPE
   FOR rec IN C LOOP
      DBMS_OUTPUT.PUT_LINE(
         'Num: '    || rec.department_id   ||
         ' | Nom: ' || rec.department_name ||
         ' | Chef: '|| rec.manager_id      ||
         ' | Masse salariale: ' || ROUND(rec.massesal, 2)
      );
   END LOOP;
END;
/

*/