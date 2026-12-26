FUNCTION Begrenzen : REAL
  VAR_INPUT
    Wert : REAL;
    Min : REAL;
    Max : REAL;
  END_VAR

  IF Wert < Min THEN
      Begrenzen := Min;
    ELSIF Wert > Max THEN
      Begrenzen := Max;
    ELSE
      Begrenzen := Wert;
    END_IF;
END_FUNCTION

PROGRAM main
  VAR
    Soll_Eingabe : REAL;
    Soll_g : REAL;
    _TMP_Begrenzen8872396_ENO : BOOL;
    _TMP_Begrenzen8872396_OUT : REAL;
  END_VAR

  _TMP_Begrenzen8872396_OUT := Begrenzen(EN := TRUE, Wert := Soll_Eingabe, Min := 100.0, Max := 900.0, ENO => _TMP_Begrenzen8872396_ENO);
  IF _TMP_Begrenzen8872396_ENO THEN
      Soll_g := _TMP_Begrenzen8872396_OUT;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
