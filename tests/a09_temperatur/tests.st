
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST '4 mA = -50, 12 mA = +50, 20 mA = +150'
  p.TT1_Roh := 13107; p(); ASSERT_NEAR(p.Temperatur, -50.0, 0.01);
  p.TT1_Roh := 39321; p(); ASSERT_NEAR(p.Temperatur, 50.0, 0.01);
  p.TT1_Roh := 65535; p(); ASSERT_NEAR(p.Temperatur, 150.0, 0.01);
END_TEST
