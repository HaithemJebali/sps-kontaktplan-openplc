
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Skalierung 4...20 mA auf 0...1000 g'
  p.LT1_Roh := 13107; p(); ASSERT_NEAR(p.Gewicht_g, 0.0, 0.1); ASSERT_FALSE(p.Drahtbruch);
  p.LT1_Roh := 65535; p(); ASSERT_NEAR(p.Gewicht_g, 1000.0, 0.1);
  p.LT1_Roh := 39321; p(); ASSERT_NEAR(p.Gewicht_g, 500.0, 0.1);
  p.LT1_Roh := 0; p(); ASSERT_TRUE(p.Drahtbruch);
END_TEST
