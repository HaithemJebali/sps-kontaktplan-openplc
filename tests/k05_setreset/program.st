PROGRAM main
  VAR
    S1_Ein AT %IX0.0 : BOOL;
    S0_Aus AT %IX0.1 : BOOL;
    K1_Motor AT %QX0.0 : BOOL;
    K2_Motor AT %QX0.1 : BOOL;
  END_VAR

  IF S1_Ein THEN
    K1_Motor := TRUE; (*set*)
  END_IF;
  IF NOT(S0_Aus) THEN
    K1_Motor := FALSE; (*reset*)
  END_IF;
  IF NOT(S0_Aus) THEN
    K2_Motor := FALSE; (*reset*)
  END_IF;
  IF S1_Ein THEN
    K2_Motor := TRUE; (*set*)
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
