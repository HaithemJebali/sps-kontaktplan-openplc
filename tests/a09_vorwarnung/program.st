PROGRAM main
  VAR
    Deckel : CTD;
    Deckel_Rest : INT;
  END_VAR
  VAR
    B4_Deckel_entnommen AT %IX0.0 : BOOL;
    S4_Magazin_gefuellt AT %IX0.1 : BOOL;
    H4_Magazin_leer AT %QX0.0 : BOOL;
    H5_Deckel_nachfuellen AT %QX0.1 : BOOL;
  END_VAR
  VAR
    _TMP_LT6838170_ENO : BOOL;
    _TMP_LT6838170_OUT : BOOL;
  END_VAR

  Deckel(CD := B4_Deckel_entnommen, LD := S4_Magazin_gefuellt, PV := 50);
  H4_Magazin_leer := Deckel.Q;
  Deckel_Rest := Deckel.CV;
  _TMP_LT6838170_OUT := LT(EN := TRUE, IN1 := Deckel_Rest, IN2 := 10, ENO => _TMP_LT6838170_ENO);
  IF _TMP_LT6838170_ENO THEN
      H5_Deckel_nachfuellen := _TMP_LT6838170_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
