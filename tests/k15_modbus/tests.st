
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Start und Stopp ueber Merker'
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_TRUE(p.Q1_Band); ASSERT_EQ(p.Stueck, 1);
  p.Cmd_Stopp := TRUE; p(); ASSERT_FALSE(p.Q1_Band); ASSERT_EQ(p.Stueck, 0);
END_TEST
