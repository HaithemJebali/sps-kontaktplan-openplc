PROGRAM main
  VAR
    Ebene_unten : CTUD;
    Ebene_oben : CTUD;
    Belegt_unten : INT;
    Belegt_oben : INT;
  END_VAR
  VAR
    B1_Ein_unten AT %IX0.0 : BOOL;
    B2_Aus_unten AT %IX0.1 : BOOL;
    B3_Ein_oben AT %IX0.2 : BOOL;
    B4_Aus_oben AT %IX0.3 : BOOL;
    S9_Korrektur_Null AT %IX0.4 : BOOL;
    H1_Unten_besetzt AT %QX0.0 : BOOL;
    H2_Oben_besetzt AT %QX0.1 : BOOL;
    H3_Gesamt_besetzt AT %QX0.2 : BOOL;
  END_VAR

  Ebene_unten(CU := B1_Ein_unten, CD := B2_Aus_unten, R := S9_Korrektur_Null, PV := 20);
  H1_Unten_besetzt := Ebene_unten.QU;
  Belegt_unten := Ebene_unten.CV;
  Ebene_oben(CU := B3_Ein_oben, CD := B4_Aus_oben, R := S9_Korrektur_Null, PV := 20);
  H2_Oben_besetzt := Ebene_oben.QU;
  Belegt_oben := Ebene_oben.CV;
  H3_Gesamt_besetzt := H2_Oben_besetzt AND H1_Unten_besetzt;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
