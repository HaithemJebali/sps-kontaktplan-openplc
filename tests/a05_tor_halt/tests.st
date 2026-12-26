
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Gegenrichtung haelt nur an, zweiter Druck faehrt'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE; p();
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S2_Zu := TRUE; p(); ASSERT_FALSE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
  p(); p(); ASSERT_FALSE(p.K2_Zu);
  p.S2_Zu := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
  p.S2_Zu := TRUE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
END_TEST
