PROGRAM main
  VAR_EXTERNAL
    Pumpe_laeuft : BOOL;
  END_VAR
  VAR
    Anforderung : BOOL;
    Freigabe : BOOL;
  END_VAR
  VAR
    S1_Hand_Ein AT %IX0.0 : BOOL;
    S5_Auto AT %IX0.1 : BOOL;
    B2_Hoch AT %IX0.2 : BOOL;
    F1_Motorschutz_ok AT %IX0.3 : BOOL;
    K1_Pumpe AT %QX0.0 : BOOL;
    H1_Stoerung AT %QX0.1 : BOOL;
  END_VAR

  Anforderung := B2_Hoch AND S5_Auto OR S1_Hand_Ein AND NOT(S5_Auto);
  Freigabe := F1_Motorschutz_ok;
  K1_Pumpe := Freigabe AND Anforderung;
  Pumpe_laeuft := Freigabe AND Anforderung;
  H1_Stoerung := NOT(F1_Motorschutz_ok);
END_PROGRAM


CONFIGURATION Config0
  VAR_GLOBAL
    Pumpe_laeuft : BOOL;
  END_VAR

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
