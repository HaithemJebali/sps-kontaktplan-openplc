FUNCTION_BLOCK Mischer
  VAR_INPUT
    Start : BOOL;
    Stopp_ok : BOOL;
    Leer : BOOL;
    Mitte : BOOL;
    Voll : BOOL;
  END_VAR
  VAR_OUTPUT
    Ventil_A : BOOL;
    Ventil_B : BOOL;
    Ruehrer : BOOL;
    Ablass : BOOL;
    Schritt : INT;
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

PROGRAM main
  VAR
    Kette : Mischer;
    Schritt : INT;
  END_VAR
  VAR
    S1_Start AT %IX0.0 : BOOL;
    S0_Stopp AT %IX0.1 : BOOL;
    B1_Leer AT %IX0.5 : BOOL;
    B2_Mitte AT %IX0.6 : BOOL;
    B3_Voll AT %IX0.7 : BOOL;
    Y1_Ventil_A AT %QX0.0 : BOOL;
    Y2_Ventil_B AT %QX0.1 : BOOL;
    M1_Ruehrer AT %QX0.2 : BOOL;
    Y3_Ablass AT %QX0.3 : BOOL;
  END_VAR

  Kette(Start := S1_Start, Stopp_ok := S0_Stopp, Leer := B1_Leer, Mitte := B2_Mitte, Voll := B3_Voll);
  Y1_Ventil_A := Kette.Ventil_A;
  Y2_Ventil_B := Kette.Ventil_B;
  M1_Ruehrer := Kette.Ruehrer;
  Y3_Ablass := Kette.Ablass;
  Schritt := Kette.Schritt;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
