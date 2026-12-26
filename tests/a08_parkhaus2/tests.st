
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Gesamt besetzt nur bei zwei vollen Ebenen'
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  p.B1_Ein_unten := TRUE; p(); p.B1_Ein_unten := FALSE; p();
  ASSERT_TRUE(p.H1_Unten_besetzt); ASSERT_FALSE(p.H3_Gesamt_besetzt);
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  p.B3_Ein_oben := TRUE; p(); p.B3_Ein_oben := FALSE; p();
  ASSERT_TRUE(p.H3_Gesamt_besetzt);
  p.B4_Aus_oben := TRUE; p(); p.B4_Aus_oben := FALSE; p();
  ASSERT_FALSE(p.H3_Gesamt_besetzt); ASSERT_EQ(p.Belegt_oben, 19);
END_TEST
