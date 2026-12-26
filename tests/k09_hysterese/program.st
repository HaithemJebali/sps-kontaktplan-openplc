PROGRAM main
  VAR
    Ein_ab : INT := 80;
    Aus_unter : INT := 20;
    Ueber_Ein : BOOL;
    Unter_Aus : BOOL;
    Pumpe : RS;
  END_VAR
  VAR
    Fuellstand AT %IW1 : INT;
    K1_Pumpe AT %QX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_GE8288338_ENO : BOOL;
    _TMP_GE8288338_OUT : BOOL;
    _TMP_LT3622872_ENO : BOOL;
    _TMP_LT3622872_OUT : BOOL;
  END_VAR

  _TMP_GE8288338_OUT := GE(EN := TRUE, IN1 := Fuellstand, IN2 := Ein_ab, ENO => _TMP_GE8288338_ENO);
  IF _TMP_GE8288338_ENO THEN
      Ueber_Ein := _TMP_GE8288338_OUT;
  END_IF;
  _TMP_LT3622872_OUT := LT(EN := TRUE, IN1 := Fuellstand, IN2 := Aus_unter, ENO => _TMP_LT3622872_ENO);
  IF _TMP_LT3622872_ENO THEN
      Unter_Aus := _TMP_LT3622872_OUT;
  END_IF;
  Pumpe(S := Ueber_Ein, R1 := Unter_Aus);
  K1_Pumpe := Pumpe.Q1;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
