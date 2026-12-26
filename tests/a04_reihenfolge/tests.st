
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Pumpe reagiert einen Zyklus spaeter'
  p.S5_Auto := TRUE; p.B2_Hoch := TRUE; p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_FALSE(p.K1_Pumpe);
  p(); ASSERT_TRUE(p.K1_Pumpe);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe); ASSERT_TRUE(p.H1_Stoerung);
  p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
