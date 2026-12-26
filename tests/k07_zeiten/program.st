PROGRAM main
  VAR
    T_Ein : TON;
    T_Aus : TOF;
    T_Impuls : TP;
    ET_Ein : TIME;
  END_VAR
  VAR
    S1 AT %IX0.0 : BOOL;
    S2 AT %IX0.1 : BOOL;
    S3 AT %IX0.2 : BOOL;
    Q_TON AT %QX0.0 : BOOL;
    Q_TOF AT %QX0.1 : BOOL;
    Q_TP AT %QX0.2 : BOOL;
  END_VAR

  T_Ein(IN := S1, PT := T#3s);
  Q_TON := T_Ein.Q;
  ET_Ein := T_Ein.ET;
  T_Aus(IN := S2, PT := T#3s);
  Q_TOF := T_Aus.Q;
  T_Impuls(IN := S3, PT := T#3s);
  Q_TP := T_Impuls.Q;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
