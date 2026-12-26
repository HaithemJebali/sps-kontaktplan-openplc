PROGRAM main
  VAR
    Pumpe_Anforderung : BOOL;
    Pumpe_Freigabe : BOOL;
  END_VAR
  VAR
    S5_Auto AT %IX0.0 : BOOL;
    B2_Hoch AT %IX0.1 : BOOL;
    S8_Hand_Pumpe AT %IX0.2 : BOOL;
    B1_Trocken AT %IX0.3 : BOOL;
    F2_Pumpe_ok AT %IX0.4 : BOOL;
    K1_Pumpe_alt AT %QX0.0 : BOOL;
    K1_Pumpe AT %QX0.1 : BOOL;
  END_VAR

  K1_Pumpe_alt := F2_Pumpe_ok AND NOT(B1_Trocken) AND B2_Hoch AND S5_Auto OR F2_Pumpe_ok AND NOT(B1_Trocken) AND S8_Hand_Pumpe AND NOT(S5_Auto);
  Pumpe_Anforderung := B2_Hoch AND S5_Auto OR S8_Hand_Pumpe AND NOT(S5_Auto);
  Pumpe_Freigabe := F2_Pumpe_ok AND NOT(B1_Trocken);
  K1_Pumpe := Pumpe_Freigabe AND Pumpe_Anforderung;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
