
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Rezeptwahl'
  p(); ASSERT_NEAR(p.Sollgewicht_g, 500.0, 0.01);
  p.S2_Rezept_B := TRUE; p(); ASSERT_NEAR(p.Sollgewicht_g, 330.0, 0.01);
  p.S2_Rezept_B := FALSE; p(); ASSERT_NEAR(p.Sollgewicht_g, 330.0, 0.01);
  p.S1_Rezept_A := TRUE; p(); ASSERT_NEAR(p.Sollgewicht_g, 500.0, 0.01);
END_TEST
