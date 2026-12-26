FUNCTION_BLOCK Meldung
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
    _TMP_R_TRIG10912847 : R_TRIG;
    _TMP_R_TRIG3856585 : R_TRIG;
  END_VAR

  _TMP_R_TRIG10912847(CLK := Ursache);
  IF _TMP_R_TRIG10912847.Q THEN
    Neu := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG3856585(CLK := Quittieren);
  IF _TMP_R_TRIG3856585.Q THEN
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
    M_Motorschutz : Meldung;
    M_NotHalt : Meldung;
    M_Vorrat : Meldung;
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
    Q1_Band : BOOL;
    T_Laufzeit : TON;
    Ursache_Laufzeit : BOOL;
    M_Laufzeit : Meldung;
    Aktiv_Laufzeit : BOOL;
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
    B1_Flasche AT %IX0.4 : BOOL;
    H24_Laufzeit AT %QX0.4 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG8139584 : R_TRIG;
    _TMP_R_TRIG7934361 : R_TRIG;
    _TMP_R_TRIG3116150 : R_TRIG;
    _TMP_R_TRIG3614303 : R_TRIG;
    _TMP_MOVE9821954_ENO : BOOL;
    _TMP_MOVE9821954_OUT : INT;
    _TMP_MOVE7869400_ENO : BOOL;
    _TMP_MOVE7869400_OUT : INT;
    _TMP_MOVE9350118_ENO : BOOL;
    _TMP_MOVE9350118_OUT : INT;
    _TMP_MOVE9148538_ENO : BOOL;
    _TMP_MOVE9148538_OUT : INT;
    _TMP_MOVE3051950_ENO : BOOL;
    _TMP_MOVE3051950_OUT : INT;
  END_VAR

  T_Hell(IN := NOT(Pause_um), PT := T#500ms);
  Takt := T_Hell.Q;
  T_Dunkel(IN := Takt, PT := T#500ms);
  Pause_um := T_Dunkel.Q;
  Ursache_Motorschutz := NOT(F1_Motorschutz_ok);
  Ursache_NotHalt := NOT(K0_NotHalt_ok);
  Ursache_Vorrat := NOT(B5_Vorrat_ok);
  T_Laufzeit(IN := NOT(B1_Flasche) AND Q1_Band, PT := T#20s);
  Ursache_Laufzeit := T_Laufzeit.Q;
  M_Motorschutz(Ursache := Ursache_Motorschutz, Quittieren := S3_Quittieren, Takt := Takt);
  H21_Motorschutz := M_Motorschutz.Anzeige;
  Aktiv_Motorschutz := M_Motorschutz.Aktiv;
  M_NotHalt(Ursache := Ursache_NotHalt, Quittieren := S3_Quittieren, Takt := Takt);
  H22_NotHalt := M_NotHalt.Anzeige;
  Aktiv_NotHalt := M_NotHalt.Aktiv;
  M_Vorrat(Ursache := Ursache_Vorrat, Quittieren := S3_Quittieren, Takt := Takt);
  H23_Vorrat := M_Vorrat.Anzeige;
  Aktiv_Vorrat := M_Vorrat.Aktiv;
  M_Laufzeit(Ursache := Ursache_Laufzeit, Quittieren := S3_Quittieren, Takt := Takt);
  H24_Laufzeit := M_Laufzeit.Anzeige;
  Aktiv_Laufzeit := M_Laufzeit.Aktiv;
  Stoerung := Aktiv_Laufzeit OR Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  H2_Sammelstoerung := Aktiv_Laufzeit OR Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  _TMP_R_TRIG8139584(CLK := Ursache_Motorschutz);
  _TMP_MOVE9821954_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG8139584.Q, IN := 1, ENO => _TMP_MOVE9821954_ENO);
  IF _TMP_MOVE9821954_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE9821954_ENO THEN
      Erstwert := _TMP_MOVE9821954_OUT;
  END_IF;
  _TMP_R_TRIG7934361(CLK := Ursache_NotHalt);
  _TMP_MOVE7869400_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG7934361.Q, IN := 2, ENO => _TMP_MOVE7869400_ENO);
  IF _TMP_MOVE7869400_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE7869400_ENO THEN
      Erstwert := _TMP_MOVE7869400_OUT;
  END_IF;
  _TMP_R_TRIG3116150(CLK := Ursache_Vorrat);
  _TMP_MOVE9350118_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG3116150.Q, IN := 3, ENO => _TMP_MOVE9350118_ENO);
  IF _TMP_MOVE9350118_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE9350118_ENO THEN
      Erstwert := _TMP_MOVE9350118_OUT;
  END_IF;
  _TMP_R_TRIG3614303(CLK := Ursache_Laufzeit);
  _TMP_MOVE9148538_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG3614303.Q, IN := 4, ENO => _TMP_MOVE9148538_ENO);
  IF _TMP_MOVE9148538_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE9148538_ENO THEN
      Erstwert := _TMP_MOVE9148538_OUT;
  END_IF;
  _TMP_MOVE3051950_OUT := MOVE(EN := Erstwert_gesetzt AND NOT(Stoerung), IN := 0, ENO => _TMP_MOVE3051950_ENO);
  IF _TMP_MOVE3051950_ENO THEN
    Erstwert_gesetzt := FALSE; (*reset*)
  END_IF;
  IF _TMP_MOVE3051950_ENO THEN
      Erstwert := _TMP_MOVE3051950_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
