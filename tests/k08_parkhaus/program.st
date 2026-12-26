PROGRAM main
  VAR
    Plaetze : CTUD;
    Belegt : INT;
  END_VAR
  VAR
    B1_Einfahrt AT %IX0.0 : BOOL;
    B2_Ausfahrt AT %IX0.1 : BOOL;
    S9_Korrektur_Null AT %IX0.2 : BOOL;
    H1_Besetzt AT %QX0.0 : BOOL;
    H2_Frei AT %QX0.1 : BOOL;
  END_VAR

  Plaetze(CU := B1_Einfahrt, CD := B2_Ausfahrt, R := S9_Korrektur_Null, PV := 20);
  H1_Besetzt := Plaetze.QU;
  Belegt := Plaetze.CV;
  H2_Frei := NOT(H1_Besetzt);
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
