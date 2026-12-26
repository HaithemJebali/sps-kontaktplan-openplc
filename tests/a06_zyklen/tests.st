
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Sieben Zyklen Pegel, ein Zyklus Impuls'
VAR i : INT; n_pegel : INT; n_impuls : INT; END_VAR
  FOR i := 1 TO 7 DO
    p.S1 := TRUE; p();
    n_pegel := n_pegel + 1;
    IF p.Impuls_steigend THEN n_impuls := n_impuls + 1; END_IF;
  END_FOR;
  p.S1 := FALSE; p();
  ASSERT_EQ(n_pegel, 7); ASSERT_EQ(n_impuls, 1);
END_TEST
