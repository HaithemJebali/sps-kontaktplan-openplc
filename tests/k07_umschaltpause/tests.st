
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Richtungswechsel erst nach Pause'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p(); ADVANCE_TIME(600000000); p();
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S1_Auf := TRUE; p(); ASSERT_FALSE(p.K2_Zu);
  p(); ASSERT_FALSE(p.K1_Auf);
  ADVANCE_TIME(300000000); p(); ASSERT_FALSE(p.K1_Auf);
  ADVANCE_TIME(200000000); p(); p(); ASSERT_TRUE(p.K1_Auf);
END_TEST
