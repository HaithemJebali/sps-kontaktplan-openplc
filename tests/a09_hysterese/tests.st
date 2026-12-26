
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Modellbehaelter: Zufluss +1, Pumpe -2 pro Zyklus'
VAR i : INT; n_schmal : INT; n_breit : INT; alt : BOOL; END_VAR
  p.Fuellstand := 50;
  FOR i := 1 TO 3000 DO
    p();
    IF p.K1_Pumpe <> alt THEN n_schmal := n_schmal + 1; END_IF; alt := p.K1_Pumpe;
    IF p.K1_Pumpe THEN p.Fuellstand := p.Fuellstand - 1; ELSE p.Fuellstand := p.Fuellstand + 1; END_IF;
  END_FOR;
  p.Ein_ab := 90; p.Aus_unter := 10;
  FOR i := 1 TO 3000 DO
    p();
    IF p.K1_Pumpe <> alt THEN n_breit := n_breit + 1; END_IF; alt := p.K1_Pumpe;
    IF p.K1_Pumpe THEN p.Fuellstand := p.Fuellstand - 1; ELSE p.Fuellstand := p.Fuellstand + 1; END_IF;
  END_FOR;
  ASSERT_TRUE(n_breit < n_schmal);
  ASSERT_TRUE(n_schmal >= 48 AND n_schmal <= 52);
  ASSERT_TRUE(n_breit >= 36 AND n_breit <= 40);
END_TEST
