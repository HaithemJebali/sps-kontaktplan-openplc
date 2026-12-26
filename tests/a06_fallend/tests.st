
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Eine Flasche, die lange steht, zaehlt einmal – beim Verlassen'
VAR i : INT; END_VAR
  p.B1_Flasche := TRUE;
  FOR i := 1 TO 200 DO p(); END_FOR;
  ASSERT_EQ(p.Stueck, 0);
  p.B1_Flasche := FALSE; p(); p();
  ASSERT_EQ(p.Stueck, 1);
END_TEST
