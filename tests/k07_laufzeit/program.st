PROGRAM main
  VAR
    Laufzeit : TON;
    Laufzeit_um : BOOL;
  END_VAR
  VAR
    K1_Band AT %QX0.0 : BOOL;
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    B1_Flasche AT %IX0.2 : BOOL;
    S3_Quittieren AT %IX0.3 : BOOL;
    H2_Stoerung AT %QX0.1 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG9286469 : R_TRIG;
  END_VAR

  K1_Band := NOT(H2_Stoerung) AND NOT(B1_Flasche) AND S0_Stopp AND (K1_Band OR S1_Start);
  Laufzeit(IN := K1_Band, PT := T#10s);
  Laufzeit_um := Laufzeit.Q;
  IF Laufzeit_um THEN
    H2_Stoerung := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG9286469(CLK := S3_Quittieren);
  IF _TMP_R_TRIG9286469.Q THEN
    H2_Stoerung := FALSE; (*reset*)
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
