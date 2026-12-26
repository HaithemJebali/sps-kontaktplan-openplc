
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Vorwarnung ab 9 Deckeln'
  p.S4_Magazin_gefuellt := TRUE; p(); p.S4_Magazin_gefuellt := FALSE; p();
  ASSERT_FALSE(p.H5_Deckel_nachfuellen);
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
  ASSERT_EQ(p.Deckel_Rest, 10); ASSERT_FALSE(p.H5_Deckel_nachfuellen);
  p.B4_Deckel_entnommen := TRUE; p(); p.B4_Deckel_entnommen := FALSE; p();
  ASSERT_TRUE(p.H5_Deckel_nachfuellen); ASSERT_FALSE(p.H4_Magazin_leer);
END_TEST
