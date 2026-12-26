(* Schrittkette in ST mit CASE *)

FUNCTION_BLOCK Mischer
  VAR_INPUT
    Start : BOOL;
    Stopp_ok : BOOL; (* Stopp nicht betätigt *)
    Leer : BOOL;
    Mitte : BOOL;
    Voll : BOOL;
  END_VAR
  VAR_OUTPUT
    Ventil_A : BOOL;
    Ventil_B : BOOL;
    Ruehrer : BOOL;
    Ablass : BOOL;
    Schritt : INT; (* aktiver Schritt 0…4 *)
  END_VAR
  VAR
    Ruehrzeit : TON;
  END_VAR

  (* Schrittkette des Mischbehaelters aus Kapitel 11, Schritt als Zahl *)
  Ruehrzeit(IN := (Schritt = 3), PT := T#10s);
  IF Stopp_ok THEN
    CASE Schritt OF
      0: IF Start AND Leer THEN Schritt := 1; END_IF;
      1: IF Mitte THEN Schritt := 2; END_IF;
      2: IF Voll THEN Schritt := 3; END_IF;
      3: IF Ruehrzeit.Q THEN Schritt := 4; END_IF;
      4: IF Leer THEN Schritt := 0; END_IF;
    END_CASE;
  END_IF;
  Ventil_A := (Schritt = 1) AND Stopp_ok;
  Ventil_B := (Schritt = 2) AND Stopp_ok;
  Ruehrer := (Schritt = 3) AND Stopp_ok;
  Ablass := (Schritt = 4) AND Stopp_ok;

END_FUNCTION_BLOCK