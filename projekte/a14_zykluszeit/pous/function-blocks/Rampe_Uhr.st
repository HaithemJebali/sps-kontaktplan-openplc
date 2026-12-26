(* Rampe, die ihre Zykluszeit selbst misst *)

FUNCTION_BLOCK Rampe_Uhr
  VAR_INPUT
    Ziel : REAL;
    Steigung : REAL := 10.0; (* maximale Änderung pro Sekunde *)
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