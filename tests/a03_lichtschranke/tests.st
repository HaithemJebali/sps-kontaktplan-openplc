
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Freie Lichtschranke: Tor faehrt nicht zu'
  p.B2_Unten_frei := TRUE; p.B3_LS_frei := TRUE; p.S2_Zu := TRUE; p();
  ASSERT_FALSE(p.K2_Zu);
END_TEST
TEST 'Unterbrochene Lichtschranke oder Drahtbruch: Tor faehrt zu'
  p.B2_Unten_frei := TRUE; p.B3_LS_frei := FALSE; p.S2_Zu := TRUE; p();
  ASSERT_TRUE(p.K2_Zu);
END_TEST
