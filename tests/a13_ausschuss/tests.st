
SETUP
VAR
  p : main;
END_VAR
END_SETUP

TEST 'Eine Charge mit drei Flaschen'
  p.Chargengroesse := 3;
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H2_Sammelstoerung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.H1_Betrieb);
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 39321; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 1);
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 39321; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 2);
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 39321; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 3);
  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H1_Betrieb); ASSERT_TRUE(p.H3_Charge_fertig);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_EQ(p.Stueck, 0); ASSERT_TRUE(p.X1); ASSERT_FALSE(p.H3_Charge_fertig); ASSERT_TRUE(p.Q1_Band);
END_TEST
TEST 'Stopp beim Fuellen schliesst das Ventil, Start setzt fort'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.Y1_Fuellventil);
  p.S0_Stopp := FALSE; p(); p.S0_Stopp := TRUE; p();
  ASSERT_FALSE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.H1_Betrieb);
  ADVANCE_TIME(30000000000); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Fuellzeit ueberschritten: Stoerung, Quittieren, weiter'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  p.B1_Flasche := TRUE; p();
  ADVANCE_TIME(9900000000); p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  ADVANCE_TIME(100000000); p(); p();
  ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_TRUE(p.Aktiv_Fuellzeit); ASSERT_FALSE(p.Y1_Fuellventil); ASSERT_FALSE(p.H1_Betrieb);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_FALSE(p.Y1_Fuellventil);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p(); ASSERT_FALSE(p.H2_Sammelstoerung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.Y1_Fuellventil); ASSERT_TRUE(p.X2);
END_TEST
TEST 'Keine Flasche nach 20 s'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ADVANCE_TIME(19000000000); p(); ASSERT_TRUE(p.Q1_Band);
  ADVANCE_TIME(1000000000); p(); p();
  ASSERT_TRUE(p.Aktiv_Keine_Flasche); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.X1);
END_TEST
TEST 'Drahtbruch der Waage verhindert den Start'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.BT1_Roh := 0; p(); p();
  ASSERT_TRUE(p.Aktiv_Waage); ASSERT_TRUE(p.H2_Sammelstoerung);
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_FALSE(p.H1_Betrieb); ASSERT_TRUE(p.X0);
END_TEST
TEST 'Motorschutz loest im Betrieb aus'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.Q1_Band);
  p.F1_Motorschutz_ok := FALSE; p(); p();
  ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.H2_Sammelstoerung); ASSERT_TRUE(p.X1);
END_TEST
TEST 'Handbetrieb: Tippen, Ventil nur mit Flasche, Stoerung sperrt'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  p.S5_Auto := FALSE; p();
  ASSERT_TRUE(p.X0); ASSERT_FALSE(p.X1); ASSERT_FALSE(p.Q1_Band); ASSERT_FALSE(p.H1_Betrieb);
  p.S8_Hand_Band := TRUE; p(); ASSERT_TRUE(p.Q1_Band);
  p.S8_Hand_Band := FALSE; p(); ASSERT_FALSE(p.Q1_Band);
  p.S9_Hand_Ventil := TRUE; p(); ASSERT_FALSE(p.Y1_Fuellventil);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.Y1_Fuellventil);
  p.B5_Vorrat_ok := FALSE; p(); p(); ASSERT_FALSE(p.Y1_Fuellventil);
END_TEST

TEST 'Zu schwere Flasche zaehlt nicht und meldet Ausschuss'
  p.S0_Stopp := TRUE; p.S5_Auto := TRUE; p.F1_Motorschutz_ok := TRUE; p.K0_NotHalt_ok := TRUE; p.B5_Vorrat_ok := TRUE; p.BT1_Roh := 13107; p();
  p.S1_Start := TRUE; p(); p.S1_Start := FALSE; p();
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 39321; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 1); ASSERT_FALSE(p.H4_Ausschuss);
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 40370; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 1); ASSERT_TRUE(p.H4_Ausschuss); ASSERT_TRUE(p.X1);
  ASSERT_TRUE(p.X1); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := TRUE; p(); ASSERT_TRUE(p.X2); ASSERT_FALSE(p.Q1_Band); ASSERT_TRUE(p.Y1_Fuellventil);
  ADVANCE_TIME(3000000000); p.BT1_Roh := 39321; p(); ASSERT_TRUE(p.X3); ASSERT_FALSE(p.Y1_Fuellventil);
  ADVANCE_TIME(1000000000); p(); p(); ASSERT_TRUE(p.X4); ASSERT_TRUE(p.Q1_Band);
  p.B1_Flasche := FALSE; p.BT1_Roh := 13107; p();
  ASSERT_EQ(p.Stueck, 2); ASSERT_TRUE(p.H4_Ausschuss);
  p.S3_Quittieren := TRUE; p(); p.S3_Quittieren := FALSE; p(); ASSERT_FALSE(p.H4_Ausschuss);
END_TEST
