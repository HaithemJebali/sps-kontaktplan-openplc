PROGRAM main
  VAR
    S1_Ein AT %IX0.0 : BOOL;
    S0_Aus AT %IX0.1 : BOOL;
    K1_Motor AT %QX0.0 : BOOL;
    K2_Motor AT %QX0.1 : BOOL;
  END_VAR

  K1_Motor := S0_Aus AND (K1_Motor OR S1_Ein);
  K2_Motor := S1_Ein OR S0_Aus AND K2_Motor;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
