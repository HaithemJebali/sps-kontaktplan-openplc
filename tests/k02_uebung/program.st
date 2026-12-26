PROGRAM main
  VAR
    S1_Taster AT %IX0.0 : BOOL;
    H1_Lampe AT %QX0.0 : BOOL;
    H2_Bereit AT %QX0.1 : BOOL;
  END_VAR

  H1_Lampe := S1_Taster;
  H2_Bereit := NOT(S1_Taster);
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
