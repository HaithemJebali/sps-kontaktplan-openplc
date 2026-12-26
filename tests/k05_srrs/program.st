PROGRAM main
  VAR
    Aus_betaetigt : BOOL;
    RS_Motor : RS;
    SR_Motor : SR;
  END_VAR
  VAR
    S1_Ein AT %IX0.0 : BOOL;
    S0_Aus AT %IX0.1 : BOOL;
    K1_Motor AT %QX0.0 : BOOL;
    K2_Motor AT %QX0.1 : BOOL;
  END_VAR

  Aus_betaetigt := NOT(S0_Aus);
  RS_Motor(S := S1_Ein, R1 := Aus_betaetigt);
  K1_Motor := RS_Motor.Q1;
  SR_Motor(S1 := S1_Ein, R := Aus_betaetigt);
  K2_Motor := SR_Motor.Q1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
