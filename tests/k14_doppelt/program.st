PROGRAM main
  VAR
    S5_Auto AT %IX0.0 : BOOL;
    S7_Lampentest AT %IX0.1 : BOOL;
    H1_Auto AT %QX0.0 : BOOL;
    H1_Auto_richtig AT %QX0.1 : BOOL;
  END_VAR

  H1_Auto := S5_Auto;
  H1_Auto := S7_Lampentest;
  H1_Auto_richtig := S5_Auto OR S7_Lampentest;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
