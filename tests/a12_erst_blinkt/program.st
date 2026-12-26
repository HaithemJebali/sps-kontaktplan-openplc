FUNCTION_BLOCK Meldung_E
  VAR_INPUT
    Ursache : BOOL;
    Quittieren : BOOL;
    Takt : BOOL;
    Takt_schnell : BOOL;
    Erst : BOOL;
  END_VAR
  VAR_OUTPUT
    Anzeige : BOOL;
    Aktiv : BOOL;
    Neu : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG4793564 : R_TRIG;
    _TMP_R_TRIG5833688 : R_TRIG;
  END_VAR

  _TMP_R_TRIG4793564(CLK := Ursache);
  IF _TMP_R_TRIG4793564.Q THEN
    Neu := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG5833688(CLK := Quittieren);
  IF _TMP_R_TRIG5833688.Q THEN
    Neu := FALSE; (*reset*)
  END_IF;
  Aktiv := Neu OR Ursache;
  Anzeige := Takt AND NOT(Erst) AND Neu OR Takt_schnell AND Erst AND Neu OR Ursache AND NOT(Neu);
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    Ursache_Motorschutz : BOOL;
    Ursache_NotHalt : BOOL;
    Ursache_Vorrat : BOOL;
    M_Motorschutz : Meldung_E;
    M_NotHalt : Meldung_E;
    M_Vorrat : Meldung_E;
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
    Takt_schnell : BOOL;
    Pause2_um : BOOL;
    T_Hell2 : TON;
    T_Dunkel2 : TON;
    Erst_1 : BOOL;
    Erst_2 : BOOL;
    Erst_3 : BOOL;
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
    _TMP_R_TRIG3361477 : R_TRIG;
    _TMP_R_TRIG9708337 : R_TRIG;
    _TMP_R_TRIG8423437 : R_TRIG;
    _TMP_EQ6811139_ENO : BOOL;
    _TMP_EQ6811139_OUT : BOOL;
    _TMP_EQ10071097_ENO : BOOL;
    _TMP_EQ10071097_OUT : BOOL;
    _TMP_EQ5629925_ENO : BOOL;
    _TMP_EQ5629925_OUT : BOOL;
    _TMP_MOVE5059345_ENO : BOOL;
    _TMP_MOVE5059345_OUT : INT;
    _TMP_MOVE4224738_ENO : BOOL;
    _TMP_MOVE4224738_OUT : INT;
    _TMP_MOVE8022059_ENO : BOOL;
    _TMP_MOVE8022059_OUT : INT;
    _TMP_MOVE7529980_ENO : BOOL;
    _TMP_MOVE7529980_OUT : INT;
  END_VAR

  T_Hell(IN := NOT(Pause_um), PT := T#500ms);
  Takt := T_Hell.Q;
  T_Dunkel(IN := Takt, PT := T#500ms);
  Pause_um := T_Dunkel.Q;
  T_Hell2(IN := NOT(Pause2_um), PT := T#125ms);
  Takt_schnell := T_Hell2.Q;
  T_Dunkel2(IN := Takt_schnell, PT := T#125ms);
  Pause2_um := T_Dunkel2.Q;
  _TMP_EQ6811139_OUT := EQ(EN := TRUE, IN1 := Erstwert, IN2 := 1, ENO => _TMP_EQ6811139_ENO);
  IF _TMP_EQ6811139_ENO THEN
      Erst_1 := _TMP_EQ6811139_OUT;
  END_IF;
  _TMP_EQ10071097_OUT := EQ(EN := TRUE, IN1 := Erstwert, IN2 := 2, ENO => _TMP_EQ10071097_ENO);
  IF _TMP_EQ10071097_ENO THEN
      Erst_2 := _TMP_EQ10071097_OUT;
  END_IF;
  _TMP_EQ5629925_OUT := EQ(EN := TRUE, IN1 := Erstwert, IN2 := 3, ENO => _TMP_EQ5629925_ENO);
  IF _TMP_EQ5629925_ENO THEN
      Erst_3 := _TMP_EQ5629925_OUT;
  END_IF;
  Ursache_Motorschutz := NOT(F1_Motorschutz_ok);
  Ursache_NotHalt := NOT(K0_NotHalt_ok);
  Ursache_Vorrat := NOT(B5_Vorrat_ok);
  M_Motorschutz(Ursache := Ursache_Motorschutz, Quittieren := S3_Quittieren, Takt := Takt, Takt_schnell := Takt_schnell, Erst := Erst_1);
  H21_Motorschutz := M_Motorschutz.Anzeige;
  Aktiv_Motorschutz := M_Motorschutz.Aktiv;
  M_NotHalt(Ursache := Ursache_NotHalt, Quittieren := S3_Quittieren, Takt := Takt, Takt_schnell := Takt_schnell, Erst := Erst_2);
  H22_NotHalt := M_NotHalt.Anzeige;
  Aktiv_NotHalt := M_NotHalt.Aktiv;
  M_Vorrat(Ursache := Ursache_Vorrat, Quittieren := S3_Quittieren, Takt := Takt, Takt_schnell := Takt_schnell, Erst := Erst_3);
  H23_Vorrat := M_Vorrat.Anzeige;
  Aktiv_Vorrat := M_Vorrat.Aktiv;
  Stoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  H2_Sammelstoerung := Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat;
  _TMP_R_TRIG3361477(CLK := Ursache_Motorschutz);
  _TMP_MOVE5059345_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG3361477.Q, IN := 1, ENO => _TMP_MOVE5059345_ENO);
  IF _TMP_MOVE5059345_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE5059345_ENO THEN
      Erstwert := _TMP_MOVE5059345_OUT;
  END_IF;
  _TMP_R_TRIG9708337(CLK := Ursache_NotHalt);
  _TMP_MOVE4224738_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG9708337.Q, IN := 2, ENO => _TMP_MOVE4224738_ENO);
  IF _TMP_MOVE4224738_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE4224738_ENO THEN
      Erstwert := _TMP_MOVE4224738_OUT;
  END_IF;
  _TMP_R_TRIG8423437(CLK := Ursache_Vorrat);
  _TMP_MOVE8022059_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG8423437.Q, IN := 3, ENO => _TMP_MOVE8022059_ENO);
  IF _TMP_MOVE8022059_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE8022059_ENO THEN
      Erstwert := _TMP_MOVE8022059_OUT;
  END_IF;
  _TMP_MOVE7529980_OUT := MOVE(EN := Erstwert_gesetzt AND NOT(Stoerung), IN := 0, ENO => _TMP_MOVE7529980_ENO);
  IF _TMP_MOVE7529980_ENO THEN
    Erstwert_gesetzt := FALSE; (*reset*)
  END_IF;
  IF _TMP_MOVE7529980_ENO THEN
      Erstwert := _TMP_MOVE7529980_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
