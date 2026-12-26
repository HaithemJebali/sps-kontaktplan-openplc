FUNCTION_BLOCK Ventil
  VAR_INPUT
    Auf : BOOL;
    Freigabe : BOOL;
    Ist_auf : BOOL;
    Ist_zu : BOOL;
  END_VAR
  VAR_OUTPUT
    Befehl : BOOL;
    Stoerung : BOOL;
  END_VAR
  VAR
    T_Auf : TON;
    T_Zu : TON;
    Auf_zu_lang : BOOL;
    Zu_zu_lang : BOOL;
  END_VAR

  Befehl := Freigabe AND Auf;
  T_Auf(IN := NOT(Ist_auf) AND Befehl, PT := T#2s);
  Auf_zu_lang := T_Auf.Q;
  T_Zu(IN := NOT(Ist_zu) AND NOT(Befehl), PT := T#2s);
  Zu_zu_lang := T_Zu.Q;
  Stoerung := Auf_zu_lang OR Zu_zu_lang;
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    V1 : Ventil;
  END_VAR
  VAR
    S1_Auf AT %IX0.0 : BOOL;
    B1_Ist_auf AT %IX0.1 : BOOL;
    B2_Ist_zu AT %IX0.2 : BOOL;
    Y1_Ventil AT %QX0.0 : BOOL;
    H1_Stoerung AT %QX0.1 : BOOL;
  END_VAR

  V1(Auf := S1_Auf, Freigabe := TRUE, Ist_auf := B1_Ist_auf, Ist_zu := B2_Ist_zu);
  Y1_Ventil := V1.Befehl;
  H1_Stoerung := V1.Stoerung;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
