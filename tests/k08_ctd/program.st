PROGRAM main
  VAR
    Deckel : CTD;
    Deckel_Rest : INT;
  END_VAR
  VAR
    B4_Deckel_entnommen AT %IX0.0 : BOOL;
    S4_Magazin_gefuellt AT %IX0.1 : BOOL;
    H4_Magazin_leer AT %QX0.0 : BOOL;
  END_VAR

  Deckel(CD := B4_Deckel_entnommen, LD := S4_Magazin_gefuellt, PV := 50);
  H4_Magazin_leer := Deckel.Q;
  Deckel_Rest := Deckel.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
