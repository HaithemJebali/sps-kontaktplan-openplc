FUNCTION_BLOCK Rampe
  VAR_INPUT
    Ziel : REAL;
    Steigung : REAL := 10.0;
    Zyklus_s : REAL := 0.02;
  END_VAR
  VAR_OUTPUT
    Wert : REAL;
    Erreicht : BOOL;
  END_VAR
  VAR
    Schritt : REAL;
    Abstand : REAL;
  END_VAR

  (* Sollwertrampe: Wert folgt Ziel mit hoechstens Steigung pro Sekunde *)
    Schritt := Steigung * Zyklus_s;
    Abstand := Ziel - Wert;
    IF Abstand > Schritt THEN
      Wert := Wert + Schritt;
    ELSIF Abstand < -Schritt THEN
      Wert := Wert - Schritt;
    ELSE
      Wert := Ziel;
    END_IF;
    Erreicht := (Wert = Ziel);
END_FUNCTION_BLOCK

PROGRAM main
  VAR
    Drehzahl_Soll : REAL := 1500.0;
    Drehzahl_Ziel : REAL;
    Drehzahl_Rampe : REAL;
    R1 : Rampe;
    Hochgelaufen : BOOL;
  END_VAR
  VAR
    S1_Ein AT %IX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_MOVE1657480_ENO : BOOL;
    _TMP_MOVE1657480_OUT : REAL;
    _TMP_MOVE2201540_ENO : BOOL;
    _TMP_MOVE2201540_OUT : REAL;
  END_VAR

  _TMP_MOVE1657480_OUT := MOVE(EN := S1_Ein, IN := Drehzahl_Soll, ENO => _TMP_MOVE1657480_ENO);
  IF _TMP_MOVE1657480_ENO THEN
      Drehzahl_Ziel := _TMP_MOVE1657480_OUT;
  END_IF;
  _TMP_MOVE2201540_OUT := MOVE(EN := NOT(S1_Ein), IN := 0.0, ENO => _TMP_MOVE2201540_ENO);
  IF _TMP_MOVE2201540_ENO THEN
      Drehzahl_Ziel := _TMP_MOVE2201540_OUT;
  END_IF;
  R1(EN := TRUE, Ziel := Drehzahl_Ziel, Steigung := 500.0, Zyklus_s := 0.02);
  IF R1.ENO THEN
      Drehzahl_Rampe := R1.Wert;
  END_IF;
  IF R1.ENO THEN
      Hochgelaufen := R1.Erreicht;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
