PROGRAM main
  VAR
    T1 : TON;
    T2 : TOF;
    T3 : TP;
  END_VAR
  VAR
    IN_Signal AT %IX0.0 : BOOL;
    Q_TON AT %QX0.0 : BOOL;
    Q_TOF AT %QX0.1 : BOOL;
    Q_TP AT %QX0.2 : BOOL;
  END_VAR

  T1(IN := IN_Signal, PT := T#2s);
  Q_TON := T1.Q;
  T2(IN := IN_Signal, PT := T#2s);
  Q_TOF := T2.Q;
  T3(IN := IN_Signal, PT := T#2s);
  Q_TP := T3.Q;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
