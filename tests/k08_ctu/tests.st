
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'zaehlt Flanken, nicht Zyklen'
  p.B1_Flasche := TRUE; p(); p(); p(); p.B1_Flasche := FALSE; p();
  ASSERT_EQ(p.Stueck, 1);
END_TEST
TEST 'Charge voll nach sechs Flaschen'
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ASSERT_FALSE(p.H3_Charge_voll); ASSERT_EQ(p.Stueck, 5);
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ASSERT_TRUE(p.H3_Charge_voll);
END_TEST
TEST 'OpenPLC: CV bleibt bei PV stehen'
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  p.B1_Flasche := TRUE; p(); p.B1_Flasche := FALSE; p();
  ASSERT_EQ(p.Stueck, 6);
  p.S3_Neue_Charge := TRUE; p(); ASSERT_EQ(p.Stueck, 0); ASSERT_FALSE(p.H3_Charge_voll);
END_TEST
TEST 'Ruecksetzen hat Vorrang'
  p.S3_Neue_Charge := TRUE; p.B1_Flasche := TRUE; p(); ASSERT_EQ(p.Stueck, 0);
END_TEST
