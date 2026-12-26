
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Auf faehrt bis Endlage'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p();
  ASSERT_TRUE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
  p.B1_Oben_frei := FALSE; p();
  ASSERT_FALSE(p.K1_Auf);
END_TEST
TEST 'Beide Taster: nichts bewegt sich'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p.S2_Zu := TRUE; p();
  ASSERT_FALSE(p.K1_Auf); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Lichtschranke stoppt Zufahren'
  p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S2_Zu := TRUE; p(); ASSERT_TRUE(p.K2_Zu);
  p.B3_LS_frei := FALSE; p(); ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Drahtbruch am Endschalter wirkt wie erreichte Endlage'
  p.B1_Oben_frei := FALSE; p.S1_Auf := TRUE; p();
  ASSERT_FALSE(p.K1_Auf);
END_TEST
