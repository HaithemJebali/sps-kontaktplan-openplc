
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Doppelte Spule: in Automatik oeffnet das Ventil nie'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2);
  ASSERT_FALSE(p.Y1_Fuellventil);
END_TEST
TEST 'Im Handbetrieb funktioniert es'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S5_Auto := FALSE; p.B1_Flasche := TRUE; p.S9_Hand_Ventil := TRUE; p();
  ASSERT_TRUE(p.Y1_Fuellventil);
END_TEST
