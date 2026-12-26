FUNCTION_BLOCK Meldung_Q
  VAR_INPUT
    Ursache : BOOL;
    Quittieren : BOOL;
    Takt : BOOL;
  END_VAR
  VAR_OUTPUT
    Anzeige : BOOL;
    Aktiv : BOOL;
    Neu : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG1564663 : R_TRIG;
    _TMP_R_TRIG2569713 : R_TRIG;
  END_VAR

  _TMP_R_TRIG1564663(CLK := Ursache);
  IF _TMP_R_TRIG1564663.Q THEN
    Neu := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG2569713(CLK := Quittieren);
  IF NOT(Ursache) AND _TMP_R_TRIG2569713.Q THEN
    Neu := FALSE; (*reset*)
  END_IF;
  Aktiv := Neu OR Ursache;
  Anzeige := Takt AND Neu OR Ursache AND NOT(Neu);
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    Ursache_Motorschutz : BOOL;
    Ursache_NotHalt : BOOL;
    Ursache_Vorrat : BOOL;
    M_Motorschutz : Meldung_Q;
    M_NotHalt : Meldung_Q;
    M_Vorrat : Meldung_Q;
    Aktiv_Motorschutz : BOOL;
    Aktiv_NotHalt : BOOL;
    Aktiv_Vorrat : BOOL;
    Stoerung : BOOL;
    Erstwert : INT;
    Erstwert_gesetzt : BOOL;
    Takt : BOOL;
    Pause_um : BOOL;
    T_Hell : TON;
    T_Dunkel : TON;
  END_VAR
  VAR
    F1_Motorschutz_ok AT %IX0.0 : BOOL;
    K0_NotHalt_ok AT %IX0.1 : BOOL;
    B5_Vorrat_ok AT %IX0.2 : BOOL;
    S3_Quittieren AT %IX0.3 : BOOL;
    H2_Sammelstoerung AT %QX0.0 : BOOL;
    H21_Motorschutz AT %QX0.1 : BOOL;
    H22_NotHalt AT %QX0.2 : BOOL;
    H23_Vorrat AT %QX0.3 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG7712900 : R_TRIG;
    _TMP_R_TRIG5166978 : R_TRIG;
    _TMP_R_TRIG10245637 : R_TRIG;
    _TMP_MOVE8415085_ENO : BOOL;
    _TMP_MOVE8415085_OUT : INT;
    _TMP_MOVE10680003_ENO : BOOL;
    _TMP_MOVE10680003_OUT : INT;
    _TMP_MOVE8694694_ENO : BOOL;
    _TMP_MOVE8694694_OUT : INT;
    _TMP_MOVE5546586_ENO : BOOL;
    _TMP_MOVE5546586_OUT : INT;
  END_VAR

  T_Hell(IN := NOT(Pause_um), PT := T#500ms);
  Takt := T_Hell.Q;
  T_Dunkel(IN := Takt, PT := T#500ms);
  Pause_um := T_Dunkel.Q;
  Ursache_Motorschutz := NOT(F1_Motorschutz_ok);
  Ursache_NotHalt := NOT(K0_NotHalt_ok);
  Ursache_Vorrat := NOT(B5_Vorrat_ok);
  M_Motorschutz(Ursache := Ursache_Motorschutz, Quittieren := S3_Quittieren, Takt := Takt);
  H21_Motorschutz := M_Motorschutz.Anzeige;
  Aktiv_Motorschutz := M_Motorschutz.Aktiv;
  M_NotHalt(Ursache := Ursache_NotHalt, Quittieren := S3_Quittieren, Takt := Takt);
  H22_NotHalt := M_NotHalt.Anzeige;
  Aktiv_NotHalt := M_NotHalt.Aktiv;
  M_Vorrat(Ursache := Ursache_Vorrat, Quittieren := S3_Quittieren, Takt := Takt);
  H23_Vorrat := M_Vorrat.Anzeige;
  Aktiv_Vorrat := M_Vorrat.Aktiv;
  Stoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  H2_Sammelstoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  _TMP_R_TRIG7712900(CLK := Ursache_Motorschutz);
  _TMP_MOVE8415085_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG7712900.Q, IN := 1, ENO => _TMP_MOVE8415085_ENO);
  IF _TMP_MOVE8415085_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE8415085_ENO THEN
      Erstwert := _TMP_MOVE8415085_OUT;
  END_IF;
  _TMP_R_TRIG5166978(CLK := Ursache_NotHalt);
  _TMP_MOVE10680003_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG5166978.Q, IN := 2, ENO => _TMP_MOVE10680003_ENO);
  IF _TMP_MOVE10680003_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE10680003_ENO THEN
      Erstwert := _TMP_MOVE10680003_OUT;
  END_IF;
  _TMP_R_TRIG10245637(CLK := Ursache_Vorrat);
  _TMP_MOVE8694694_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG10245637.Q, IN := 3, ENO => _TMP_MOVE8694694_ENO);
  IF _TMP_MOVE8694694_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE8694694_ENO THEN
      Erstwert := _TMP_MOVE8694694_OUT;
  END_IF;
  _TMP_MOVE5546586_OUT := MOVE(EN := Erstwert_gesetzt AND NOT(Stoerung), IN := 0, ENO => _TMP_MOVE5546586_ENO);
  IF _TMP_MOVE5546586_ENO THEN
    Erstwert_gesetzt := FALSE; (*reset*)
  END_IF;
  IF _TMP_MOVE5546586_ENO THEN
      Erstwert := _TMP_MOVE5546586_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
