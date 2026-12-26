
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Quittieren bei anstehender Ursache wirkt nicht'
VAR an : INT; aus : INT; END_VAR
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.F1_Motorschutz_ok := FALSE; p();
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_TRUE(p.M_Motorschutz.Neu);
  p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_TRUE(p.M_Motorschutz.Neu); ASSERT_TRUE(p.H2_Sammelstoerung);
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ADVANCE_TIME(100000000); p(); IF p.H21_Motorschutz THEN an := an + 1; ELSE aus := aus + 1; END_IF;
  ASSERT_GT(an, 5); ASSERT_GT(aus, 5);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p();
  ASSERT_FALSE(p.M_Motorschutz.Neu); ASSERT_FALSE(p.H21_Motorschutz); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
