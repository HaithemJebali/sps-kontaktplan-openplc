
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Begrenzer'
  p.Soll_Eingabe := 50.0; p(); ASSERT_NEAR(p.Soll_g, 100.0, 0.001);
  p.Soll_Eingabe := 500.0; p(); ASSERT_NEAR(p.Soll_g, 500.0, 0.001);
  p.Soll_Eingabe := 1200.0; p(); ASSERT_NEAR(p.Soll_g, 900.0, 0.001);
END_TEST
