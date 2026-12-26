PROGRAM main
  VAR
    Tastendruck : BOOL;
  END_VAR
  VAR
    S1_Taster AT %IX0.0 : BOOL;
    H1_Licht AT %QX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG1246323 : R_TRIG;
  END_VAR

  _TMP_R_TRIG1246323(CLK := S1_Taster);
  Tastendruck := _TMP_R_TRIG1246323.Q;
  H1_Licht := H1_Licht AND NOT(Tastendruck) OR NOT(H1_Licht) AND Tastendruck;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
