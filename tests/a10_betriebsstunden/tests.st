
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Volle Stunden zaehlen, angefangene Stunde geht beim Stopp verloren'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ADVANCE_TIME(3600000000000); p(); p(); ADVANCE_TIME(20000000); p();
  ASSERT_EQ(p.Stunden, 1);
  ADVANCE_TIME(3600000000000); p(); p(); ADVANCE_TIME(20000000); p();
  ADVANCE_TIME(1800000000000); p();
  ASSERT_EQ(p.Stunden, 2);
  p.S0_Stopp := FALSE; p(); p.S0_Stopp := TRUE; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ADVANCE_TIME(1800000000000); p(); ASSERT_EQ(p.Stunden, 2);
  ADVANCE_TIME(1800000000000); p(); p(); ASSERT_EQ(p.Stunden, 3);
END_TEST
