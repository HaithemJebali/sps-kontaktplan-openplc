
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Automatik: Pumpe folgt dem Schwimmer'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B2_Hoch := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.S1_Hand_Ein := FALSE; p.B2_Hoch := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Hand: Taster wirkt, Schwimmer nicht'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := FALSE; p.B2_Hoch := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.S1_Hand_Ein := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
END_TEST
TEST 'Motorschutz sperrt und meldet'
  p.F1_Motorschutz_ok := FALSE; p.S5_Auto := FALSE; p.S1_Hand_Ein := TRUE;
  p(); ASSERT_FALSE(p.K1_Pumpe); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
TEST 'globale Variable folgt dem Schuetz'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := FALSE; p.S1_Hand_Ein := TRUE; p();
  ASSERT_TRUE(p.Pumpe_laeuft);
END_TEST
