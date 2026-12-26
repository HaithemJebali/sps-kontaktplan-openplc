
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Neue Meldung blinkt, quittiert leuchtet sie, ohne Ursache erlischt sie'
VAR an : INT; aus : INT; END_VAR
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  ASSERT_FALSE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := FALSE; p();
  ASSERT_TRUE(p.H2_Sammelstoerung);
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
  ASSERT_TRUE(p.H21_Motorschutz); ADVANCE_TIME(600000000); p(); ASSERT_TRUE(p.H21_Motorschutz);
  ASSERT_TRUE(p.H2_Sammelstoerung);
  p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_FALSE(p.H21_Motorschutz); ASSERT_FALSE(p.H2_Sammelstoerung);
END_TEST
TEST 'Kurze Stoerung bleibt bis zur Quittierung stehen'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.B5_Vorrat_ok := FALSE; p(); p.B5_Vorrat_ok := TRUE; p();
  ASSERT_TRUE(p.H2_Sammelstoerung);
  p.S3_Quittieren := TRUE; p();
  ASSERT_FALSE(p.H2_Sammelstoerung); ASSERT_FALSE(p.H23_Vorrat);
END_TEST
TEST 'Erstwert merkt sich die erste von mehreren Stoerungen'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p();
  p.K0_NotHalt_ok := FALSE; p();
  p.F1_Motorschutz_ok := FALSE; p();
  ASSERT_EQ(p.Erstwert, 2);
  p.K0_NotHalt_ok := TRUE; p.F1_Motorschutz_ok := TRUE; p();
  ASSERT_EQ(p.Erstwert, 2);
  p.S3_Quittieren := TRUE; p(); p();
  ASSERT_EQ(p.Erstwert, 0);
END_TEST
TEST 'Klemmender Quittiertaster: neue Stoerung blinkt trotzdem'
  p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE;
  p.S3_Quittieren := TRUE; p(); p();
  p.F1_Motorschutz_ok := FALSE; p(); p();
  ASSERT_TRUE(p.M_Motorschutz.Neu);
END_TEST
