
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Ein- und Ausfahrt'
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B2_Ausfahrt := TRUE; p(); p.B2_Ausfahrt := FALSE; p();
  ASSERT_EQ(p.Belegt, 2); ASSERT_TRUE(p.H2_Frei);
END_TEST
TEST 'voll bei 20'
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  ASSERT_TRUE(p.H1_Besetzt); ASSERT_FALSE(p.H2_Frei);
  p.B2_Ausfahrt := TRUE; p(); p.B2_Ausfahrt := FALSE; p();
  ASSERT_FALSE(p.H1_Besetzt); ASSERT_TRUE(p.H2_Frei);
END_TEST
TEST 'gleichzeitige Ein- und Ausfahrt aendert nichts'
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p(); p.B1_Einfahrt := FALSE; p();
  p.B1_Einfahrt := TRUE; p.B2_Ausfahrt := TRUE; p();
  ASSERT_EQ(p.Belegt, 5);
END_TEST
