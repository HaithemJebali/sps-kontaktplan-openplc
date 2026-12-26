
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Laden und Herunterzaehlen'
  p.S4_Magazin_gefuellt := TRUE; p(); p.S4_Magazin_gefuellt := FALSE; p();
  ASSERT_EQ(p.Deckel_Rest, 50); ASSERT_FALSE(p.H4_Magazin_leer);
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  ASSERT_EQ(p.Deckel_Rest, 1); ASSERT_FALSE(p.H4_Magazin_leer);
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  ASSERT_EQ(p.Deckel_Rest, 0); ASSERT_TRUE(p.H4_Magazin_leer);
END_TEST
TEST 'Ohne Laden ist der Zaehler leer'
  p(); ASSERT_TRUE(p.H4_Magazin_leer);
END_TEST
