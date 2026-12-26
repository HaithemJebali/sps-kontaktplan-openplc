
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Normaler Ablauf: kein Fehler'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  ASSERT_FALSE(p.H9_Kette_Fehler);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p(); ASSERT_FALSE(p.H9_Kette_Fehler);
END_TEST
TEST 'Zwei Schritte oder keiner: Fehler'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.B1_Leer := TRUE; p();
  p.X2 := TRUE; p(); ASSERT_TRUE(p.H9_Kette_Fehler);
  p.X0 := FALSE; p.X2 := FALSE; p(); ASSERT_TRUE(p.H9_Kette_Fehler);
END_TEST
