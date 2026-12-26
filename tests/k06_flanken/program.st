PROGRAM main
  VAR
    Impuls_steigend : BOOL;
    Impuls_fallend : BOOL;
    Impuls_Baustein : BOOL;
    Impuls_Spule : BOOL;
    Flanke_S1 : R_TRIG;
  END_VAR
  VAR
    S1 AT %IX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG4032921 : R_TRIG;
    _TMP_F_TRIG2707049 : F_TRIG;
    _TMP_R_TRIG10657574 : R_TRIG;
  END_VAR

  _TMP_R_TRIG4032921(CLK := S1);
  Impuls_steigend := _TMP_R_TRIG4032921.Q;
  _TMP_F_TRIG2707049(CLK := S1);
  Impuls_fallend := _TMP_F_TRIG2707049.Q;
  Flanke_S1(CLK := S1);
  Impuls_Baustein := Flanke_S1.Q;
  _TMP_R_TRIG10657574(CLK := S1);
  Impuls_Spule := _TMP_R_TRIG10657574.Q;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
