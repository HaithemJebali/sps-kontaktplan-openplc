
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'ohne Wasser keine Pumpe'
  p.F1_Motorschutz_ok := TRUE; p.S5_Auto := TRUE; p.B2_Hoch := TRUE; p.B1_Wasser_da := FALSE;
  p(); ASSERT_FALSE(p.K1_Pumpe);
  p.B1_Wasser_da := TRUE; p(); ASSERT_TRUE(p.K1_Pumpe);
END_TEST
