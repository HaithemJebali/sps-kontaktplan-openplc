PROGRAM main
  VAR
    S1_Ein AT %IX0.0 : BOOL;
    S0_Aus AT %IX0.1 : BOOL;
    H1_Richtig AT %QX0.0 : BOOL;
    H2_Falsch AT %QX0.1 : BOOL;
  END_VAR

  H1_Richtig := S0_Aus AND S1_Ein;
  H2_Falsch := NOT(S0_Aus) AND S1_Ein;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
