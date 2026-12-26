PROGRAM main
  VAR
    Z : CTU;
    Stand : INT;
  END_VAR
  VAR
    B1 AT %IX0.0 : BOOL;
    Q AT %QX0.0 : BOOL;
  END_VAR

  Z(CU := B1, R := FALSE, PV := 0);
  Q := Z.Q;
  Stand := Z.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
