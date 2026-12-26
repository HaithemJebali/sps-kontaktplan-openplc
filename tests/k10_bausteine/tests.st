
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Band startet und haelt'
  p.S0_Stopp := TRUE; p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p.K1_RM := TRUE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_FALSE(p.H1_Stoerung_Band);
  ADVANCE_TIME(5000000000); p(); ASSERT_TRUE(p.K1_Band);
  p.S0_Stopp := FALSE; p(); ASSERT_FALSE(p.K1_Band);
END_TEST
TEST 'Fehlende Rueckmeldung: Stoerung nach 1 s'
  p.S0_Stopp := TRUE; p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE;
  ADVANCE_TIME(900000000); p(); ASSERT_TRUE(p.K1_Band); ASSERT_FALSE(p.H1_Stoerung_Band);
  ADVANCE_TIME(100000000); p(); p();
  ASSERT_TRUE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Zwei Instanzen sind unabhaengig; Ruehrer nur bei laufendem Band'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_FALSE(p.K2_Ruehrer);
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer);
END_TEST
TEST 'Ruehrer hat 3 s Ueberwachungszeit'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE;
  ADVANCE_TIME(2000000000); p(); ASSERT_FALSE(p.H2_Stoerung_Ruehrer);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.H2_Stoerung_Ruehrer);
  ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Funktion Skalieren'
  p.LT1_Roh := 39321; p(); ASSERT_NEAR(p.Gewicht_g, 500.0, 0.1);
END_TEST
