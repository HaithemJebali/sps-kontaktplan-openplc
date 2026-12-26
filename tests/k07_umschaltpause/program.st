PROGRAM main
  VAR
    Pause : TON;
    Pause_um : BOOL;
  END_VAR
  VAR
    S1_Auf AT %IX0.0 : BOOL;
    S2_Zu AT %IX0.1 : BOOL;
    S0_Halt AT %IX0.5 : BOOL;
    B1_Oben_frei AT %IX0.2 : BOOL;
    B2_Unten_frei AT %IX0.3 : BOOL;
    B3_LS_frei AT %IX0.4 : BOOL;
    K1_Auf AT %QX0.0 : BOOL;
    K2_Zu AT %QX0.1 : BOOL;
  END_VAR

  Pause(IN := NOT(K2_Zu) AND NOT(K1_Auf), PT := T#500ms);
  Pause_um := Pause.Q;
  K1_Auf := NOT(K2_Zu) AND B1_Oben_frei AND S0_Halt AND NOT(S2_Zu) AND (K1_Auf OR Pause_um AND S1_Auf);
  K2_Zu := NOT(K1_Auf) AND B3_LS_frei AND B2_Unten_frei AND S0_Halt AND NOT(S1_Auf) AND (K2_Zu OR Pause_um AND S2_Zu);
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
