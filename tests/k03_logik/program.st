PROGRAM main
  VAR
    S1 AT %IX0.0 : BOOL;
    S2 AT %IX0.1 : BOOL;
    S3 AT %IX0.2 : BOOL;
    S4 AT %IX0.3 : BOOL;
    H1_Und AT %QX0.0 : BOOL;
    H2_Oder AT %QX0.1 : BOOL;
    H3_Nicht AT %QX0.2 : BOOL;
    H4_Kombi AT %QX0.3 : BOOL;
  END_VAR

  H1_Und := S2 AND S1;
  H2_Oder := S3 OR S4;
  H3_Nicht := NOT(S1);
  H4_Kombi := S3 OR S2 AND S1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
