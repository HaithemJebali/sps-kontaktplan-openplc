
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Zweipunktverhalten'
  p.F1_Motorschutz_ok := TRUE;
  p.B1_Min := TRUE; p.B2_Max := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B2_Max := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B1_Min := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B1_Min := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Motorschutz stoppt'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Drahtbruch Minimum-Schwimmer: Pumpe bleibt aus'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := FALSE; p.B2_Max := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
