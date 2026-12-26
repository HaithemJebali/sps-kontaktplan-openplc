PROGRAM main
  VAR
    Nachlauf : TOF;
    Leuchtdauer : TIME := T#2m;
  END_VAR
  VAR
    S1_Taster AT %IX0.0 : BOOL;
    H1_Licht AT %QX0.0 : BOOL;
  END_VAR

  Nachlauf(IN := S1_Taster, PT := Leuchtdauer);
  H1_Licht := Nachlauf.Q;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
