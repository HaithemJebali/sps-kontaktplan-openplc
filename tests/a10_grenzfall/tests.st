
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Ausfall kuerzer als 1 s: nichts passiert'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer);
  p.K1_RM := FALSE; p(); ADVANCE_TIME(900000000); p(); p.K1_RM := TRUE; p();
  ASSERT_TRUE(p.K1_Band); ASSERT_TRUE(p.K2_Ruehrer); ASSERT_FALSE(p.H1_Stoerung_Band);
END_TEST
TEST 'Ausfall ab 1 s: Band gestoert, Ruehrer verliert die Freigabe'
  p.S0_Stopp := TRUE; p.K1_RM := TRUE; p.K2_RM := TRUE;
  p.S1_Start_Band := TRUE; p(); p.S1_Start_Band := FALSE; p();
  p.S2_Start_Ruehrer := TRUE; p(); p.S2_Start_Ruehrer := FALSE; p();
  p.K1_RM := FALSE; p(); ADVANCE_TIME(1000000000); p(); p();
  ASSERT_TRUE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.K2_Ruehrer);
  ASSERT_FALSE(p.H2_Stoerung_Ruehrer);
  p.K1_RM := TRUE; p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.H1_Stoerung_Band); ASSERT_FALSE(p.K1_Band); ASSERT_FALSE(p.K2_Ruehrer);
END_TEST
