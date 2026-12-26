
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Stoerung bleibt bis zur Quittierung'
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.F1_Motorschutz_ok := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.S3_Quittieren := TRUE; p(); ASSERT_FALSE(p.H2_Stoerung);
END_TEST
TEST 'Quittieren waehrend die Ursache ansteht wirkt nicht'
  p.F1_Motorschutz_ok := FALSE; p();
  p.S3_Quittieren := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
END_TEST
TEST 'Klemmender Quittiertaster unterdrueckt keine neue Stoerung'
  p.F1_Motorschutz_ok := TRUE; p.S3_Quittieren := TRUE; p(); p();
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H2_Stoerung);
  p.F1_Motorschutz_ok := TRUE; p(); ASSERT_TRUE(p.H2_Stoerung);
END_TEST
