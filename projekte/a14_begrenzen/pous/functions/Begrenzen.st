(* Wert auf Min…Max begrenzen *)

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