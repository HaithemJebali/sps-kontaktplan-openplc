
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'ohne EN bleibt OUT stehen'
  p.Messen := TRUE; p.Fuellstand := 95; p(); ASSERT_TRUE(p.Zu_hoch);
  p.Messen := FALSE; p.Fuellstand := 10; p(); ASSERT_TRUE(p.Zu_hoch);
  p.Messen := TRUE; p(); ASSERT_FALSE(p.Zu_hoch);
END_TEST
