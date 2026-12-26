PROGRAM main
  VAR
    Flasche_raus : BOOL;
    Zaehler : CTU;
    Stueck : INT;
  END_VAR
  VAR
    B1_Flasche AT %IX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_F_TRIG2381214 : F_TRIG;
  END_VAR

  _TMP_F_TRIG2381214(CLK := B1_Flasche);
  Flasche_raus := _TMP_F_TRIG2381214.Q;
  Zaehler(CU := Flasche_raus, R := FALSE, PV := 1000);
  Stueck := Zaehler.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
