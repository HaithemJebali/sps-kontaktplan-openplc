
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Doppelte Spule: das letzte Netzwerk gewinnt'
  p.S5_Auto := TRUE; p.S7_Lampentest := FALSE; p();
  ASSERT_FALSE(p.H1_Auto);
  ASSERT_TRUE(p.H1_Auto_richtig);
  p.S5_Auto := FALSE; p.S7_Lampentest := TRUE; p();
  ASSERT_TRUE(p.H1_Auto); ASSERT_TRUE(p.H1_Auto_richtig);
END_TEST
