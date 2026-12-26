PROGRAM main
  VAR
    Zaehler : CTU;
  END_VAR
  VAR
    Cmd_Start AT %MX0.0 : BOOL;
    Cmd_Stopp AT %MX0.1 : BOOL;
    Q1_Band AT %QX0.0 : BOOL;
    Stueck AT %QW0 : INT;
  END_VAR

  Q1_Band := NOT(Cmd_Stopp) AND (Cmd_Start OR Q1_Band);
  Zaehler(CU := Cmd_Start, R := Cmd_Stopp, PV := 32767);
  Stueck := Zaehler.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
