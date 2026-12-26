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
    _TMP_R_TRIG10459494 : R_TRIG;
    _TMP_R_TRIG3043192 : R_TRIG;
  END_VAR

  _TMP_R_TRIG10459494(CLK := Ursache);
  IF _TMP_R_TRIG10459494.Q THEN
    Neu := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG3043192(CLK := Quittieren);
  IF _TMP_R_TRIG3043192.Q THEN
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
    Neu_Motorschutz : BOOL;
    Neu_NotHalt : BOOL;
    Neu_Vorrat : BOOL;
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
    H9_Hupe AT %QX0.4 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG9494191 : R_TRIG;
    _TMP_R_TRIG9535866 : R_TRIG;
    _TMP_R_TRIG10737882 : R_TRIG;
    _TMP_MOVE6324607_ENO : BOOL;
    _TMP_MOVE6324607_OUT : INT;
    _TMP_MOVE10409136_ENO : BOOL;
    _TMP_MOVE10409136_OUT : INT;
    _TMP_MOVE6642723_ENO : BOOL;
    _TMP_MOVE6642723_OUT : INT;
    _TMP_MOVE9053411_ENO : BOOL;
    _TMP_MOVE9053411_OUT : INT;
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
  Neu_Motorschutz := M_Motorschutz.Neu;
  M_NotHalt(Ursache := Ursache_NotHalt, Quittieren := S3_Quittieren, Takt := Takt);
  H22_NotHalt := M_NotHalt.Anzeige;
  Aktiv_NotHalt := M_NotHalt.Aktiv;
  Neu_NotHalt := M_NotHalt.Neu;
  M_Vorrat(Ursache := Ursache_Vorrat, Quittieren := S3_Quittieren, Takt := Takt);
  H23_Vorrat := M_Vorrat.Anzeige;
  Aktiv_Vorrat := M_Vorrat.Aktiv;
  Neu_Vorrat := M_Vorrat.Neu;
  Stoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  H2_Sammelstoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  _TMP_R_TRIG9494191(CLK := Ursache_Motorschutz);
  _TMP_MOVE6324607_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG9494191.Q, IN := 1, ENO => _TMP_MOVE6324607_ENO);
  IF _TMP_MOVE6324607_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE6324607_ENO THEN
      Erstwert := _TMP_MOVE6324607_OUT;
  END_IF;
  _TMP_R_TRIG9535866(CLK := Ursache_NotHalt);
  _TMP_MOVE10409136_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG9535866.Q, IN := 2, ENO => _TMP_MOVE10409136_ENO);
  IF _TMP_MOVE10409136_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE10409136_ENO THEN
      Erstwert := _TMP_MOVE10409136_OUT;
  END_IF;
  _TMP_R_TRIG10737882(CLK := Ursache_Vorrat);
  _TMP_MOVE6642723_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG10737882.Q, IN := 3, ENO => _TMP_MOVE6642723_ENO);
  IF _TMP_MOVE6642723_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE6642723_ENO THEN
      Erstwert := _TMP_MOVE6642723_OUT;
  END_IF;
  _TMP_MOVE9053411_OUT := MOVE(EN := Erstwert_gesetzt AND NOT(Stoerung), IN := 0, ENO => _TMP_MOVE9053411_ENO);
  IF _TMP_MOVE9053411_ENO THEN
    Erstwert_gesetzt := FALSE; (*reset*)
  END_IF;
  IF _TMP_MOVE9053411_ENO THEN
      Erstwert := _TMP_MOVE9053411_OUT;
  END_IF;
  H9_Hupe := Neu_Motorschutz OR Neu_NotHalt OR Neu_Vorrat;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
