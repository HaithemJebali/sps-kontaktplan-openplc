
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'zwei Taster schalten um'
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
  p.S1_Taster := FALSE; p.S2_Taster := TRUE; p(); ASSERT_FALSE(p.H1_Licht);
  p.S1_Taster := TRUE; p(); ASSERT_TRUE(p.H1_Licht);
END_TEST
TEST 'selbst gebaute Flanke'
  p.S3 := TRUE; p(); ASSERT_TRUE(p.S3_Impuls);
  p(); ASSERT_FALSE(p.S3_Impuls);
  p.S3 := FALSE; p(); ASSERT_FALSE(p.S3_Impuls);
  p.S3 := TRUE; p(); ASSERT_TRUE(p.S3_Impuls);
END_TEST
