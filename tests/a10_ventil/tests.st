
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Endlage rechtzeitig: keine Stoerung'
  p.B2_Ist_zu := TRUE; p(); ASSERT_FALSE(p.H1_Stoerung);
  p.S1_Auf := TRUE; p(); ASSERT_TRUE(p.Y1_Ventil);
  ADVANCE_TIME(500000000); p.B2_Ist_zu := FALSE; p();
  ADVANCE_TIME(1000000000); p.B1_Ist_auf := TRUE; p();
  ADVANCE_TIME(5000000000); p(); ASSERT_FALSE(p.H1_Stoerung);
END_TEST
TEST 'Ventil oeffnet nicht: Stoerung nach 2 s'
  p.B2_Ist_zu := TRUE; p(); p.S1_Auf := TRUE; p();
  ADVANCE_TIME(1900000000); p(); ASSERT_FALSE(p.H1_Stoerung);
  ADVANCE_TIME(100000000); p(); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
TEST 'Umsteuern startet die Ueberwachung neu'
  p.B2_Ist_zu := TRUE; p(); p.S1_Auf := TRUE; p();
  ADVANCE_TIME(1500000000); p.B2_Ist_zu := FALSE; p();
  p.S1_Auf := FALSE; p();
  ADVANCE_TIME(1500000000); p(); ASSERT_FALSE(p.H1_Stoerung);
  ADVANCE_TIME(500000000); p(); ASSERT_TRUE(p.H1_Stoerung);
END_TEST
