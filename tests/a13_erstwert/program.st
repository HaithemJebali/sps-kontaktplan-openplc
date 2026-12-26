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
    _TMP_R_TRIG5347671 : R_TRIG;
    _TMP_R_TRIG8851532 : R_TRIG;
  END_VAR

  _TMP_R_TRIG5347671(CLK := Ursache);
  IF _TMP_R_TRIG5347671.Q THEN
    Neu := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG8851532(CLK := Quittieren);
  IF _TMP_R_TRIG8851532.Q THEN
    Neu := FALSE; (*reset*)
  END_IF;
  Aktiv := Neu OR Ursache;
  Anzeige := Takt AND Neu OR Ursache AND NOT(Neu);
END_FUNCTION_BLOCK

FUNCTION Skalieren : REAL
  VAR_INPUT
    Roh : UINT;
    Roh_min : REAL;
    Roh_max : REAL;
    Wert_min : REAL;
    Wert_max : REAL;
  END_VAR

  Skalieren := (TO_REAL(Roh) - Roh_min) / (Roh_max - Roh_min) * (Wert_max - Wert_min) + Wert_min;
END_FUNCTION

PROGRAM main
  VAR
    Soll_g : REAL := 500.0;
    Chargengroesse : INT := 12;
    Gewicht_g : REAL;
    Soll_erreicht : BOOL;
    Ursache_Motorschutz : BOOL;
    Ursache_NotHalt : BOOL;
    Ursache_Vorrat : BOOL;
    Ursache_Waage : BOOL;
    M_Motorschutz : Meldung;
    M_NotHalt : Meldung;
    M_Vorrat : Meldung;
    M_Fuellzeit : Meldung;
    M_Keine_Flasche : Meldung;
    M_Waage : Meldung;
    Aktiv_Motorschutz : BOOL;
    Aktiv_NotHalt : BOOL;
    Aktiv_Vorrat : BOOL;
    Aktiv_Fuellzeit : BOOL;
    Aktiv_Keine_Flasche : BOOL;
    Aktiv_Waage : BOOL;
    Stoerung : BOOL;
    Takt : BOOL;
    Pause_um : BOOL;
    T_Hell : TON;
    T_Dunkel : TON;
    Init_fertig : BOOL;
    Betrieb : BOOL;
    Neue_Charge : BOOL;
    X0 : BOOL;
    X1 : BOOL;
    X2 : BOOL;
    X3 : BOOL;
    X4 : BOOL;
    T1 : BOOL;
    T2 : BOOL;
    T3 : BOOL;
    T4 : BOOL;
    T5 : BOOL;
    T6 : BOOL;
    T7 : BOOL;
    Zaehler : CTU;
    Stueck : INT;
    Charge_voll : BOOL;
    Band_auto : BOOL;
    T_Abtropf : TON;
    Abtropf_um : BOOL;
    T_Fuell : TON;
    Fuellzeit_um : BOOL;
    T_Band : TON;
    Bandzeit_um : BOOL;
    Erstwert : INT;
    Erstwert_gesetzt : BOOL;
  END_VAR
  VAR
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    S5_Auto AT %IX0.2 : BOOL;
    S3_Quittieren AT %IX0.3 : BOOL;
    B1_Flasche AT %IX0.4 : BOOL;
    F1_Motorschutz_ok AT %IX0.5 : BOOL;
    K0_NotHalt_ok AT %IX0.6 : BOOL;
    B5_Vorrat_ok AT %IX0.7 : BOOL;
    S8_Hand_Band AT %IX1.0 : BOOL;
    S9_Hand_Ventil AT %IX1.1 : BOOL;
    BT1_Roh AT %IW0 : UINT;
    Q1_Band AT %QX0.0 : BOOL;
    Y1_Fuellventil AT %QX0.1 : BOOL;
    H1_Betrieb AT %QX0.2 : BOOL;
    H2_Sammelstoerung AT %QX0.3 : BOOL;
    H3_Charge_fertig AT %QX0.4 : BOOL;
    H21_Motorschutz AT %QX0.5 : BOOL;
    H22_NotHalt AT %QX0.6 : BOOL;
    H23_Vorrat AT %QX0.7 : BOOL;
    H24_Fuellzeit AT %QX1.0 : BOOL;
    H25_Keine_Flasche AT %QX1.1 : BOOL;
    H26_Waage AT %QX1.2 : BOOL;
  END_VAR
  VAR CONSTANT
    Roh_3_6mA : UINT := 11796;
  END_VAR
  VAR
    _TMP_R_TRIG2512687 : R_TRIG;
    _TMP_R_TRIG8047423 : R_TRIG;
    _TMP_R_TRIG10435349 : R_TRIG;
    _TMP_R_TRIG3111040 : R_TRIG;
    _TMP_R_TRIG1683286 : R_TRIG;
    _TMP_R_TRIG8129527 : R_TRIG;
    _TMP_R_TRIG8473640 : R_TRIG;
    _TMP_R_TRIG9377166 : R_TRIG;
    _TMP_Skalieren4106929_ENO : BOOL;
    _TMP_Skalieren4106929_OUT : REAL;
    _TMP_GE2286173_ENO : BOOL;
    _TMP_GE2286173_OUT : BOOL;
    _TMP_LT1026679_ENO : BOOL;
    _TMP_LT1026679_OUT : BOOL;
    _TMP_MOVE3266732_ENO : BOOL;
    _TMP_MOVE3266732_OUT : INT;
    _TMP_MOVE6409925_ENO : BOOL;
    _TMP_MOVE6409925_OUT : INT;
    _TMP_MOVE2413677_ENO : BOOL;
    _TMP_MOVE2413677_OUT : INT;
    _TMP_MOVE6288316_ENO : BOOL;
    _TMP_MOVE6288316_OUT : INT;
    _TMP_MOVE8043700_ENO : BOOL;
    _TMP_MOVE8043700_OUT : INT;
    _TMP_MOVE1959118_ENO : BOOL;
    _TMP_MOVE1959118_OUT : INT;
    _TMP_MOVE6508971_ENO : BOOL;
    _TMP_MOVE6508971_OUT : INT;
  END_VAR

  T_Hell(IN := NOT(Pause_um), PT := T#500ms);
  Takt := T_Hell.Q;
  T_Dunkel(IN := Takt, PT := T#500ms);
  Pause_um := T_Dunkel.Q;
  _TMP_Skalieren4106929_OUT := Skalieren(EN := TRUE, Roh := BT1_Roh, Roh_min := 13107.0, Roh_max := 65535.0, Wert_min := 0.0, Wert_max := 1000.0, ENO => _TMP_Skalieren4106929_ENO);
  IF _TMP_Skalieren4106929_ENO THEN
      Gewicht_g := _TMP_Skalieren4106929_OUT;
  END_IF;
  _TMP_GE2286173_OUT := GE(EN := TRUE, IN1 := Gewicht_g, IN2 := Soll_g, ENO => _TMP_GE2286173_ENO);
  IF _TMP_GE2286173_ENO THEN
      Soll_erreicht := _TMP_GE2286173_OUT;
  END_IF;
  _TMP_LT1026679_OUT := LT(EN := TRUE, IN1 := BT1_Roh, IN2 := Roh_3_6mA, ENO => _TMP_LT1026679_ENO);
  IF _TMP_LT1026679_ENO THEN
      Ursache_Waage := _TMP_LT1026679_OUT;
  END_IF;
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
  M_Fuellzeit(Ursache := Fuellzeit_um, Quittieren := S3_Quittieren, Takt := Takt);
  H24_Fuellzeit := M_Fuellzeit.Anzeige;
  Aktiv_Fuellzeit := M_Fuellzeit.Aktiv;
  M_Keine_Flasche(Ursache := Bandzeit_um, Quittieren := S3_Quittieren, Takt := Takt);
  H25_Keine_Flasche := M_Keine_Flasche.Anzeige;
  Aktiv_Keine_Flasche := M_Keine_Flasche.Aktiv;
  M_Waage(Ursache := Ursache_Waage, Quittieren := S3_Quittieren, Takt := Takt);
  H26_Waage := M_Waage.Anzeige;
  Aktiv_Waage := M_Waage.Aktiv;
  Stoerung := Aktiv_Fuellzeit OR Aktiv_Keine_Flasche OR Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat OR Aktiv_Waage;
  H2_Sammelstoerung := Aktiv_Fuellzeit OR Aktiv_Keine_Flasche OR Aktiv_Motorschutz OR Aktiv_NotHalt OR Aktiv_Vorrat OR Aktiv_Waage;
  _TMP_R_TRIG2512687(CLK := Ursache_Motorschutz);
  _TMP_MOVE3266732_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG2512687.Q, IN := 1, ENO => _TMP_MOVE3266732_ENO);
  IF _TMP_MOVE3266732_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE3266732_ENO THEN
      Erstwert := _TMP_MOVE3266732_OUT;
  END_IF;
  _TMP_R_TRIG8047423(CLK := Ursache_NotHalt);
  _TMP_MOVE6409925_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG8047423.Q, IN := 2, ENO => _TMP_MOVE6409925_ENO);
  IF _TMP_MOVE6409925_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE6409925_ENO THEN
      Erstwert := _TMP_MOVE6409925_OUT;
  END_IF;
  _TMP_R_TRIG10435349(CLK := Ursache_Vorrat);
  _TMP_MOVE2413677_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG10435349.Q, IN := 3, ENO => _TMP_MOVE2413677_ENO);
  IF _TMP_MOVE2413677_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE2413677_ENO THEN
      Erstwert := _TMP_MOVE2413677_OUT;
  END_IF;
  _TMP_R_TRIG3111040(CLK := Fuellzeit_um);
  _TMP_MOVE6288316_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG3111040.Q, IN := 4, ENO => _TMP_MOVE6288316_ENO);
  IF _TMP_MOVE6288316_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE6288316_ENO THEN
      Erstwert := _TMP_MOVE6288316_OUT;
  END_IF;
  _TMP_R_TRIG1683286(CLK := Bandzeit_um);
  _TMP_MOVE8043700_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG1683286.Q, IN := 5, ENO => _TMP_MOVE8043700_ENO);
  IF _TMP_MOVE8043700_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE8043700_ENO THEN
      Erstwert := _TMP_MOVE8043700_OUT;
  END_IF;
  _TMP_R_TRIG8129527(CLK := Ursache_Waage);
  _TMP_MOVE1959118_OUT := MOVE(EN := NOT(Erstwert_gesetzt) AND _TMP_R_TRIG8129527.Q, IN := 6, ENO => _TMP_MOVE1959118_ENO);
  IF _TMP_MOVE1959118_ENO THEN
    Erstwert_gesetzt := TRUE; (*set*)
  END_IF;
  IF _TMP_MOVE1959118_ENO THEN
      Erstwert := _TMP_MOVE1959118_OUT;
  END_IF;
  _TMP_MOVE6508971_OUT := MOVE(EN := Erstwert_gesetzt AND NOT(Stoerung), IN := 0, ENO => _TMP_MOVE6508971_ENO);
  IF _TMP_MOVE6508971_ENO THEN
    Erstwert_gesetzt := FALSE; (*reset*)
  END_IF;
  IF _TMP_MOVE6508971_ENO THEN
      Erstwert := _TMP_MOVE6508971_OUT;
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X0 := TRUE; (*set*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X1 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X2 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X3 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X4 := FALSE; (*reset*)
    Init_fertig := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG8473640(CLK := S1_Start);
  IF NOT(Stoerung) AND S0_Stopp AND S5_Auto AND _TMP_R_TRIG8473640.Q THEN
    Betrieb := TRUE; (*set*)
  END_IF;
  IF NOT(S5_Auto) OR NOT(S0_Stopp) OR Stoerung THEN
    Betrieb := FALSE; (*reset*)
  END_IF;
  _TMP_R_TRIG9377166(CLK := S1_Start);
  Neue_Charge := _TMP_R_TRIG9377166.Q AND X0;
  T1 := Betrieb AND X0;
  T2 := Betrieb AND B1_Flasche AND X1;
  T3 := Betrieb AND Soll_erreicht AND X2;
  T4 := Betrieb AND Abtropf_um AND X3;
  T5 := Betrieb AND NOT(B1_Flasche) AND X4;
  Zaehler(CU := T5, R := Neue_Charge, PV := Chargengroesse);
  Charge_voll := Zaehler.Q;
  Stueck := Zaehler.CV;
  T6 := NOT(Charge_voll) AND T5;
  T7 := Charge_voll AND T5;
  IF T1 THEN
    X1 := TRUE; (*set*)
    X0 := FALSE; (*reset*)
  END_IF;
  IF T2 THEN
    X2 := TRUE; (*set*)
    X1 := FALSE; (*reset*)
  END_IF;
  IF T3 THEN
    X3 := TRUE; (*set*)
    X2 := FALSE; (*reset*)
  END_IF;
  IF T4 THEN
    X4 := TRUE; (*set*)
    X3 := FALSE; (*reset*)
  END_IF;
  IF T6 THEN
    X1 := TRUE; (*set*)
    X4 := FALSE; (*reset*)
  END_IF;
  IF T7 THEN
    X0 := TRUE; (*set*)
  END_IF;
  IF T7 THEN
    X4 := FALSE; (*reset*)
    Betrieb := FALSE; (*reset*)
  END_IF;
  Band_auto := Betrieb AND (X1 OR X4);
  Q1_Band := Band_auto OR NOT(Stoerung) AND S8_Hand_Band AND NOT(S5_Auto);
  Y1_Fuellventil := Betrieb AND X2 OR NOT(Stoerung) AND B1_Flasche AND S9_Hand_Ventil AND NOT(S5_Auto);
  T_Abtropf(IN := X3, PT := T#1s);
  Abtropf_um := T_Abtropf.Q;
  T_Fuell(IN := Betrieb AND X2, PT := T#10s);
  Fuellzeit_um := T_Fuell.Q;
  T_Band(IN := Betrieb AND X1, PT := T#20s);
  Bandzeit_um := T_Band.Q;
  H1_Betrieb := Betrieb;
  H3_Charge_fertig := Charge_voll AND X0;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
