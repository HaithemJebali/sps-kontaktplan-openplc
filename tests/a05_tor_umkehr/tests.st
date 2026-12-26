
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Das Programm aus Kapitel 5 kehrt im selben Zyklus um'
  p.S0_Halt := TRUE; p.B1_Oben_frei := TRUE; p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE;
  p.S1_Auf := TRUE; p(); p.S1_Auf := FALSE; p(); ASSERT_TRUE(p.K1_Auf);
  p.S2_Zu := TRUE; p(); ASSERT_FALSE(p.K1_Auf); ASSERT_TRUE(p.K2_Zu);
END_TEST
