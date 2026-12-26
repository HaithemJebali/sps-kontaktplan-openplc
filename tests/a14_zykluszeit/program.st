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

FUNCTION_BLOCK Rampe_Uhr
  VAR_INPUT
    Ziel : REAL;
    Steigung : REAL := 10.0;
  END_VAR
  VAR_OUTPUT
    Wert : REAL;
    Erreicht : BOOL;
  END_VAR
  VAR
    Uhr : TON;
    Jetzt : TIME;
    Vorher : TIME;
    dt_s : REAL;
    Schritt : REAL;
    Abstand : REAL;
  END_VAR

  (* Zeit seit dem letzten Aufruf selbst messen *)
    Uhr(IN := TRUE, PT := T#1h);
    Jetzt := Uhr.ET;
    IF Jetzt >= Vorher THEN
      dt_s := TO_REAL(TIME_TO_DINT(Jetzt - Vorher)) / 1000.0;
    ELSE
      dt_s := 0.0;
    END_IF;
    Vorher := Jetzt;
    IF Uhr.Q THEN
      Uhr(IN := FALSE);
      Vorher := T#0s;
    END_IF;
    Schritt := Steigung * dt_s;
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
    Ziel : REAL := 1500.0;
    W_fest : REAL;
    W_uhr : REAL;
    R1 : Rampe;
    R2 : Rampe_Uhr;
  END_VAR

  R1(EN := TRUE, Ziel := Ziel, Steigung := 500.0, Zyklus_s := 0.02);
  IF R1.ENO THEN
      W_fest := R1.Wert;
  END_IF;
  R2(EN := TRUE, Ziel := Ziel, Steigung := 500.0);
  IF R2.ENO THEN
      W_uhr := R2.Wert;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
