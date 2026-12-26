PROGRAM main
  VAR
    Tastendruck : BOOL;
    S3_alt : BOOL;
    S3_Impuls : BOOL;
  END_VAR
  VAR
    S1_Taster AT %IX0.0 : BOOL;
    S2_Taster AT %IX0.1 : BOOL;
    H1_Licht AT %QX0.0 : BOOL;
    S3 AT %IX0.2 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG3411826 : R_TRIG;
    _TMP_R_TRIG4809098 : R_TRIG;
  END_VAR

  _TMP_R_TRIG3411826(CLK := S1_Taster);
  _TMP_R_TRIG4809098(CLK := S2_Taster);
  Tastendruck := _TMP_R_TRIG3411826.Q OR _TMP_R_TRIG4809098.Q;
  H1_Licht := H1_Licht AND NOT(Tastendruck) OR NOT(H1_Licht) AND Tastendruck;
  S3_Impuls := NOT(S3_alt) AND S3;
  S3_alt := S3;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
