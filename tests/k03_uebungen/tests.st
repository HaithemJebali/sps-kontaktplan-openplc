
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Wechselschaltung ist XOR, Mehrheit 2 aus 3'
VAR a : INT; b : INT; c : INT; n : INT; END_VAR
  FOR a := 0 TO 1 DO FOR b := 0 TO 1 DO FOR c := 0 TO 1 DO
    p.S1 := a = 1; p.S2 := b = 1; p.S3 := c = 1; p();
    ASSERT_EQ(p.H1_Licht, p.S1 XOR p.S2);
    n := a + b + c;
    ASSERT_EQ(p.H2_Mehrheit, n >= 2);
  END_FOR; END_FOR; END_FOR;
END_TEST
