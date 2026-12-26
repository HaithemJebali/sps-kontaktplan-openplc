PROGRAM main
  VAR
    Start_angefordert : BOOL;
    T_Warn : TON;
    Warnzeit_um : BOOL;
  END_VAR
  VAR
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    K1_Band AT %QX0.0 : BOOL;
    H4_Hupe AT %QX0.1 : BOOL;
  END_VAR

  Start_angefordert := S0_Stopp AND (S1_Start OR Start_angefordert);
  T_Warn(IN := Start_angefordert, PT := T#3s);
  Warnzeit_um := T_Warn.Q;
  H4_Hupe := NOT(Warnzeit_um) AND Start_angefordert;
  K1_Band := Warnzeit_um;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
