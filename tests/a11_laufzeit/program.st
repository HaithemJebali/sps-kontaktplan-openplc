PROGRAM main
  VAR
    X0 : BOOL;
    X1 : BOOL;
    X2 : BOOL;
    X3 : BOOL;
    X4 : BOOL;
    T1 : BOOL;
    T2 : BOOL;
    T3 : BOOL;
    T4 : BOOL;
    T5 : BOOL;
    Weiter_frei : BOOL;
    Lauf_ok : BOOL;
    Init_fertig : BOOL;
    Ruehrzeit : TON;
    Ruehrzeit_um : BOOL;
    T_X1 : TON;
    T_X2 : TON;
    X1_zu_lang : BOOL;
    X2_zu_lang : BOOL;
    Kette_Stoerung : BOOL;
  END_VAR
  VAR
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    S5_Auto AT %IX0.2 : BOOL;
    S6_Einzelschritt AT %IX0.3 : BOOL;
    S7_Weiter AT %IX0.4 : BOOL;
    B1_Leer AT %IX0.5 : BOOL;
    B2_Mitte AT %IX0.6 : BOOL;
    B3_Voll AT %IX0.7 : BOOL;
    S8_Hand_Ablass AT %IX1.0 : BOOL;
    Y1_Ventil_A AT %QX0.0 : BOOL;
    Y2_Ventil_B AT %QX0.1 : BOOL;
    M1_Ruehrer AT %QX0.2 : BOOL;
    Y3_Ablass AT %QX0.3 : BOOL;
    H1_Grundstellung AT %QX0.4 : BOOL;
    S3_Quittieren AT %IX1.1 : BOOL;
    H9_Laufzeit AT %QX0.5 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG1385285 : R_TRIG;
    _TMP_R_TRIG2588292 : R_TRIG;
  END_VAR

  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X0 := TRUE; (*set*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X1 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X2 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X3 := FALSE; (*reset*)
  END_IF;
  IF NOT(Init_fertig) OR NOT(S5_Auto) THEN
    X4 := FALSE; (*reset*)
    Init_fertig := TRUE; (*set*)
  END_IF;
  T_X1(IN := X1, PT := T#60s);
  X1_zu_lang := T_X1.Q;
  T_X2(IN := X2, PT := T#60s);
  X2_zu_lang := T_X2.Q;
  IF X1_zu_lang OR X2_zu_lang THEN
    Kette_Stoerung := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG1385285(CLK := S3_Quittieren);
  IF _TMP_R_TRIG1385285.Q THEN
    Kette_Stoerung := FALSE; (*reset*)
  END_IF;
  H9_Laufzeit := Kette_Stoerung;
  _TMP_R_TRIG2588292(CLK := S7_Weiter);
  Weiter_frei := (NOT(S6_Einzelschritt) OR _TMP_R_TRIG2588292.Q) AND NOT(Kette_Stoerung) AND S0_Stopp AND S5_Auto;
  Lauf_ok := NOT(Kette_Stoerung) AND S0_Stopp AND S5_Auto;
  T1 := Weiter_frei AND B1_Leer AND S1_Start AND X0;
  T2 := Weiter_frei AND B2_Mitte AND X1;
  T3 := Weiter_frei AND B3_Voll AND X2;
  T4 := Weiter_frei AND Ruehrzeit_um AND X3;
  T5 := Weiter_frei AND B1_Leer AND X4;
  IF T1 THEN
    X1 := TRUE; (*set*)
    X0 := FALSE; (*reset*)
  END_IF;
  IF T2 THEN
    X2 := TRUE; (*set*)
    X1 := FALSE; (*reset*)
  END_IF;
  IF T3 THEN
    X3 := TRUE; (*set*)
    X2 := FALSE; (*reset*)
  END_IF;
  IF T4 THEN
    X4 := TRUE; (*set*)
    X3 := FALSE; (*reset*)
  END_IF;
  IF T5 THEN
    X0 := TRUE; (*set*)
    X4 := FALSE; (*reset*)
  END_IF;
  Y1_Ventil_A := Lauf_ok AND X1;
  Y2_Ventil_B := Lauf_ok AND X2;
  M1_Ruehrer := Lauf_ok AND X3;
  Ruehrzeit(IN := X3, PT := T#10s);
  Ruehrzeit_um := Ruehrzeit.Q;
  Y3_Ablass := Lauf_ok AND X4 OR S8_Hand_Ablass AND NOT(S5_Auto);
  H1_Grundstellung := X0;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
