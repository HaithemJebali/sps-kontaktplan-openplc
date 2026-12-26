(* Lineare Skalierung eines Rohwerts *)

FUNCTION Skalieren : REAL
  VAR_INPUT
    Roh : UINT;
    Roh_min : REAL;
    Roh_max : REAL;
    Wert_min : REAL;
    Wert_max : REAL;
  END_VAR

  Skalieren := (TO_REAL(Roh) - Roh_min) / (Roh_max - Roh_min) * (Wert_max - Wert_min) + Wert_min;

END_FUNCTION