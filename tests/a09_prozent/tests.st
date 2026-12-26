
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST '65535 wird als INT zu -1; ganzzahlige Division ergibt 0; TO_INT wird negativ'
  p.Roh := 30000; p();
  ASSERT_EQ(p.Zwischen, -30000); ASSERT_EQ(p.Prozent_falsch, 14656);
  ASSERT_EQ(p.Zwischen2, 0); ASSERT_EQ(p.Prozent_falsch2, 0);
  ASSERT_NEAR(p.Prozent, 45.78, 0.01);
  p.Roh := 50000; p();
  ASSERT_EQ(p.Roh_INT, -15536); ASSERT_EQ(p.Zwischen2, 0); ASSERT_NEAR(p.Prozent, 76.29, 0.01);
END_TEST
