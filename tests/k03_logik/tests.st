
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Wahrheitstabellen'
VAR a : INT; b : INT; c : INT; END_VAR
  FOR a := 0 TO 1 DO
    FOR b := 0 TO 1 DO
      FOR c := 0 TO 1 DO
        p.S1 := a = 1; p.S2 := b = 1; p.S3 := c = 1; p.S4 := FALSE; p();
        ASSERT_EQ(p.H1_Und, p.S1 AND p.S2);
        ASSERT_EQ(p.H2_Oder, p.S3);
        ASSERT_EQ(p.H3_Nicht, NOT p.S1);
        ASSERT_EQ(p.H4_Kombi, (p.S1 AND p.S2) OR p.S3);
      END_FOR;
    END_FOR;
  END_FOR;
  p.S3 := FALSE; p.S4 := TRUE; p();
  ASSERT_TRUE(p.H2_Oder);
END_TEST
