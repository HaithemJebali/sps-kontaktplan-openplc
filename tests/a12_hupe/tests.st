
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Hupe bis zum Quittieren, auch wenn die Ursache noch ansteht'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  ASSERT_FALSE(p.H9_Hupe);
  p.B5_Vorrat_ok := FALSE; p(); ASSERT_TRUE(p.H9_Hupe);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.H9_Hupe); ASSERT_TRUE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := FALSE; p(); ASSERT_TRUE(p.H9_Hupe);
END_TEST
