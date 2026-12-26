
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Band stoppt bei Soll_Stueck'
  p.Soll_Stueck := 2;
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_TRUE(p.Q1_Band); ASSERT_EQ(p.Stueck, 1);
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p();
  ASSERT_EQ(p.Stueck, 2); ASSERT_FALSE(p.Q1_Band);
  p.Cmd_Stopp := TRUE; p(); p.Cmd_Stopp := FALSE; p();
  ASSERT_EQ(p.Stueck, 0);
  p.Cmd_Start := TRUE; p(); p.Cmd_Start := FALSE; p(); ASSERT_TRUE(p.Q1_Band);
END_TEST
