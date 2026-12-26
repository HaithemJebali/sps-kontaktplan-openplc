PROGRAM main
  VAR
    Leer : BOOL;
    Pumpen : RS;
  END_VAR
  VAR
    B1_Min AT %IX0.0 : BOOL;
    B2_Max AT %IX0.1 : BOOL;
    F1_Motorschutz_ok AT %IX0.2 : BOOL;
    K1_Pumpe AT %QX0.0 : BOOL;
  END_VAR

  Leer := NOT(B1_Min) OR NOT(F1_Motorschutz_ok);
  Pumpen(S := B2_Max, R1 := Leer);
  K1_Pumpe := Pumpen.Q1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
