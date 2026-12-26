(* Sollwertrampe für Drehzahl oder Temperatur *)

FUNCTION_BLOCK Rampe
  VAR_INPUT
    Ziel : REAL; (* Sollwert, dem der Ausgang folgt *)
    Steigung : REAL := 10.0; (* maximale Änderung pro Sekunde *)
    Zyklus_s : REAL := 0.02; (* Zykluszeit der Task in Sekunden *)
  END_VAR
  VAR_OUTPUT
    Wert : REAL; (* begrenzter Sollwert *)
    Erreicht : BOOL; (* Wert = Ziel *)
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