
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Hysterese'
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.Fuellstand := 80; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 50; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 20; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.Fuellstand := 19; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
