
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Vergleiche'
  p.Fuellstand := 50; p(); ASSERT_FALSE(p.Zu_hoch); ASSERT_FALSE(p.H1_Warnung); ASSERT_FALSE(p.Leer);
  p.Fuellstand := 95; p(); ASSERT_TRUE(p.Zu_hoch); ASSERT_TRUE(p.H1_Warnung);
  p.Fuellstand := 0; p(); ASSERT_TRUE(p.Leer);
END_TEST
TEST 'ENO ist immer TRUE, wenn der Baustein laeuft'
  p.Fuellstand := 10; p(); ASSERT_TRUE(p.Vergleich_mit_EN);
END_TEST
