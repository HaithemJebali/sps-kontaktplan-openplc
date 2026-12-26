PROGRAM main
  VAR
    Zaehler : CTU;
    Fertig : BOOL;
  END_VAR
  VAR
    Cmd_Start AT %MX0.0 : BOOL;
    Cmd_Stopp AT %MX0.1 : BOOL;
    Q1_Band AT %QX0.0 : BOOL;
    Stueck AT %QW0 : INT;
    Soll_Stueck AT %MW0 : INT;
  END_VAR
  VAR
    _TMP_GE4974674_ENO : BOOL;
    _TMP_GE4974674_OUT : BOOL;
  END_VAR

  _TMP_GE4974674_OUT := GE(EN := TRUE, IN1 := Stueck, IN2 := Soll_Stueck, ENO => _TMP_GE4974674_ENO);
  IF _TMP_GE4974674_ENO THEN
      Fertig := _TMP_GE4974674_OUT;
  END_IF;
  Q1_Band := NOT(Fertig) AND NOT(Cmd_Stopp) AND (Cmd_Start OR Q1_Band);
  Zaehler(CU := Cmd_Start, R := Cmd_Stopp, PV := 32767);
  Stueck := Zaehler.CV;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
