/*
Énoncé
Écrire un bloc qui supprime un département. Si la suppression est impossible en raison d'employés rattachés (violation de contrainte d'intégrité référentielle ORA-02292), afficher un message clair.
*/
DECLARE
   -- Déclaration de l'exception nommée
   Viol_Contrainte  EXCEPTION;
   -- Liaison du code erreur Oracle ORA-02292 à notre exception nommée
   -- ORA-02292 = violation de contrainte d'intégrité (clé étrangère)
   PRAGMA EXCEPTION_INIT(Viol_Contrainte, -2292);
   v_deptno  dept.deptno%TYPE := &p_deptno;
BEGIN
   DELETE FROM dept
   WHERE  deptno = v_deptno;
   COMMIT;
   DBMS_OUTPUT.PUT_LINE('Département ' || v_deptno || ' supprimé avec succès.');
EXCEPTION
   -- Capture de l'erreur de contrainte référentielle
   WHEN Viol_Contrainte THEN
      DBMS_OUTPUT.PUT_LINE(
         'Suppression impossible du département ' || TO_CHAR(v_deptno) ||
         ' : des employés y sont encore affectés.'
      );
END;
/
