PROGRAM main
  VAR
    Takt : BOOL;
    Pause_um : BOOL;
    T_Hell : TON;
    T_Dunkel : TON;
  END_VAR
  VAR
    H2_Stoerung AT %QX0.0 : BOOL;
    S1 AT %IX0.0 : BOOL;
  END_VAR

  T_Hell(IN := NOT(Pause_um), PT := T#500ms);
  Takt := T_Hell.Q;
  T_Dunkel(IN := Takt, PT := T#500ms);
  Pause_um := T_Dunkel.Q;
  H2_Stoerung := NOT(Takt) AND S1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
