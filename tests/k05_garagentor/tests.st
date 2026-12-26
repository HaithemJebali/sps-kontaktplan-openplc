
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Tor faehrt nach Tastendruck bis zur Endlage'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p();
  ASSERT_TRUE(p.K1_Auf);
  p.B1_Oben_frei := FALSE; p(); ASSERT_FALSE(p.K1_Auf);
END_TEST
TEST 'Halt und Gegenrichtung stoppen'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S1_Auf := TRUE; p(); ASSERT_FALSE(p.K2_Zu); ASSERT_FALSE(p.K1_Auf);
  p(); ASSERT_TRUE(p.K1_Auf);
  p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S0_Halt := FALSE; p(); ASSERT_FALSE(p.K1_Auf);
  p.S0_Halt := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.S0_Halt := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Lichtschranke stoppt Zufahren'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); p.S2_Zu := FALSE; p(); ASSERT_TRUE(p.K2_Zu);
  p.B3_LS_frei := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
  p.B3_LS_frei := TRUE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
