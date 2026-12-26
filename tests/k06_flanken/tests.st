
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Impulse dauern genau einen Zyklus'
  p(); ASSERT_FALSE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_fallend);
  p.S1 := TRUE; p();
  ASSERT_TRUE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_fallend);
  ASSERT_TRUE(p.Impuls_Baustein); ASSERT_TRUE(p.Impuls_Spule);
  p();
  ASSERT_FALSE(p.Impuls_steigend); ASSERT_FALSE(p.Impuls_Baustein); ASSERT_FALSE(p.Impuls_Spule);
  p(); ASSERT_FALSE(p.Impuls_steigend);
  p.S1 := FALSE; p();
  ASSERT_TRUE(p.Impuls_fallend); ASSERT_FALSE(p.Impuls_steigend);
  p(); ASSERT_FALSE(p.Impuls_fallend);
END_TEST
