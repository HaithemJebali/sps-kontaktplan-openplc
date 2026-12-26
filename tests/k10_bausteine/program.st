FUNCTION_BLOCK Motor
  VAR_INPUT
    Ein : BOOL;
    Aus_ok : BOOL;
    Freigabe : BOOL;
    Rueckmeldung : BOOL;
    Quittieren : BOOL;
    Ueberwachung : TIME := T#1s;
  END_VAR
  VAR_OUTPUT
    Befehl : BOOL;
    Stoerung : BOOL;
  END_VAR
  VAR
    T_RM : TON;
    RM_fehlt : BOOL;
    _TMP_R_TRIG5597406 : R_TRIG;
  END_VAR

  Befehl := NOT(Stoerung) AND Freigabe AND Aus_ok AND (Befehl OR Ein);
  T_RM(IN := NOT(Rueckmeldung) AND Befehl, PT := Ueberwachung);
  RM_fehlt := T_RM.Q;
  IF RM_fehlt THEN
    Stoerung := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG5597406(CLK := Quittieren);
  IF _TMP_R_TRIG5597406.Q THEN
    Stoerung := FALSE; (*reset*)
  END_IF;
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
    M1 : Motor;
    M2 : Motor;
    Gewicht_g : REAL;
  END_VAR
  VAR
    S1_Start_Band AT %IX0.0 : BOOL;
    S2_Start_Ruehrer AT %IX0.1 : BOOL;
    S0_Stopp AT %IX0.2 : BOOL;
    S3_Quittieren AT %IX0.3 : BOOL;
    K1_RM AT %IX0.4 : BOOL;
    K2_RM AT %IX0.5 : BOOL;
    K1_Band AT %QX0.0 : BOOL;
    K2_Ruehrer AT %QX0.1 : BOOL;
    H1_Stoerung_Band AT %QX0.2 : BOOL;
    H2_Stoerung_Ruehrer AT %QX0.3 : BOOL;
    LT1_Roh AT %IW0 : UINT;
  END_VAR
  VAR
    _TMP_Skalieren10572559_ENO : BOOL;
    _TMP_Skalieren10572559_OUT : REAL;
  END_VAR

  M1(Ein := S1_Start_Band, Aus_ok := S0_Stopp, Freigabe := TRUE, Rueckmeldung := K1_RM, Quittieren := S3_Quittieren);
  K1_Band := M1.Befehl;
  H1_Stoerung_Band := M1.Stoerung;
  M2(Ein := S2_Start_Ruehrer, Aus_ok := S0_Stopp, Freigabe := K1_Band, Rueckmeldung := K2_RM, Quittieren := S3_Quittieren, Ueberwachung := T#3s);
  K2_Ruehrer := M2.Befehl;
  H2_Stoerung_Ruehrer := M2.Stoerung;
  _TMP_Skalieren10572559_OUT := Skalieren(EN := TRUE, Roh := LT1_Roh, Roh_min := 13107.0, Roh_max := 65535.0, Wert_min := 0.0, Wert_max := 1000.0, ENO => _TMP_Skalieren10572559_ENO);
  IF _TMP_Skalieren10572559_ENO THEN
      Gewicht_g := _TMP_Skalieren10572559_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
