
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Zweipunkt mit S/R'
  p.F1_Motorschutz_ok := TRUE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B2_Max := FALSE; p(); ASSERT_TRUE(p.K1_Pumpe);
  p.B1_Min := FALSE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
TEST 'Stoerung bei Maximum: Ruecksetzen gewinnt'
  p.F1_Motorschutz_ok := FALSE; p.B1_Min := TRUE; p.B2_Max := TRUE; p(); ASSERT_FALSE(p.K1_Pumpe);
END_TEST
