PROGRAM main
  VAR
    Betrieb : BOOL;
    Flaschen : CTU;
    Stueck : INT;
  END_VAR
  VAR
    S1_Start AT %IX0.2 : BOOL;
    S0_Stopp AT %IX0.3 : BOOL;
    B1_Flasche AT %IX0.0 : BOOL;
    S3_Neue_Charge AT %IX0.1 : BOOL;
    K1_Band AT %QX0.1 : BOOL;
    H3_Charge_voll AT %QX0.0 : BOOL;
  END_VAR

  Betrieb := S0_Stopp AND (Betrieb OR S1_Start);
  Flaschen(CU := B1_Flasche, R := S3_Neue_Charge, PV := 6);
  H3_Charge_voll := Flaschen.Q;
  Stueck := Flaschen.CV;
  K1_Band := NOT(H3_Charge_voll) AND Betrieb;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
