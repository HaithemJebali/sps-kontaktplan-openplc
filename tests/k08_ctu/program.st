PROGRAM main
  VAR
    Flaschen : CTU;
    Stueck : INT;
    Chargengroesse : INT := 6;
  END_VAR
  VAR
    B1_Flasche AT %IX0.0 : BOOL;
    S3_Neue_Charge AT %IX0.1 : BOOL;
    H3_Charge_voll AT %QX0.0 : BOOL;
  END_VAR

  Flaschen(CU := B1_Flasche, R := S3_Neue_Charge, PV := Chargengroesse);
  H3_Charge_voll := Flaschen.Q;
  Stueck := Flaschen.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
