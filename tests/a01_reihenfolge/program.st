PROGRAM main
  VAR
    Freigabe : BOOL;
  END_VAR
  VAR
    S1 AT %IX0.0 : BOOL;
    H1 AT %QX0.0 : BOOL;
  END_VAR

  H1 := Freigabe;
  Freigabe := S1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
