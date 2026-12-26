FUNCTION_BLOCK Motor_BH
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
  VAR_OUTPUT RETAIN
    Betriebsstunden : DINT;
  END_VAR
  VAR
    T_RM : TON;
    RM_fehlt : BOOL;
    T_Stunde : TON;
    Stunde_um : BOOL;
    _TMP_R_TRIG9371378 : R_TRIG;
    _TMP_ADD4822945_ENO : BOOL;
    _TMP_ADD4822945_OUT : DINT;
  END_VAR

  Befehl := NOT(Stoerung) AND Freigabe AND Aus_ok AND (Befehl OR Ein);
  T_RM(IN := NOT(Rueckmeldung) AND Befehl, PT := Ueberwachung);
  RM_fehlt := T_RM.Q;
  IF RM_fehlt THEN
    Stoerung := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG9371378(CLK := Quittieren);
  IF _TMP_R_TRIG9371378.Q THEN
    Stoerung := FALSE; (*reset*)
  END_IF;
  T_Stunde(IN := NOT(Stunde_um) AND Befehl, PT := T#1h);
  Stunde_um := T_Stunde.Q;
  _TMP_ADD4822945_OUT := ADD(EN := Stunde_um, IN1 := Betriebsstunden, IN2 := 1, ENO => _TMP_ADD4822945_ENO);
  IF _TMP_ADD4822945_ENO THEN
      Betriebsstunden := _TMP_ADD4822945_OUT;
  END_IF;
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    M1 : Motor_BH;
    Stunden : DINT;
  END_VAR
  VAR
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    K1_RM AT %IX0.2 : BOOL;
    K1_Band AT %QX0.0 : BOOL;
  END_VAR

  M1(Ein := S1_Start, Aus_ok := S0_Stopp, Freigabe := TRUE, Rueckmeldung := K1_RM, Quittieren := FALSE);
  K1_Band := M1.Befehl;
  Stunden := M1.Betriebsstunden;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
