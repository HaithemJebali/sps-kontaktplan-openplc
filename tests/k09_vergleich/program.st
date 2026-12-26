PROGRAM main
  VAR
    Fuellstand : INT;
    Zu_hoch : BOOL;
    Leer : BOOL;
    Freigabe : BOOL;
    Vergleich_mit_EN : BOOL;
  END_VAR
  VAR
    H1_Warnung AT %QX0.0 : BOOL;
  END_VAR
  VAR CONSTANT
    Grenze_hoch : INT := 90;
  END_VAR
  VAR
    _TMP_GT4274863_ENO : BOOL;
    _TMP_GT4274863_OUT : BOOL;
    _TMP_EQ7315894_ENO : BOOL;
    _TMP_EQ7315894_OUT : BOOL;
    _TMP_GT7405150_ENO : BOOL;
    _TMP_GT7405150_OUT : BOOL;
  END_VAR

  _TMP_GT4274863_OUT := GT(EN := TRUE, IN1 := Fuellstand, IN2 := Grenze_hoch, ENO => _TMP_GT4274863_ENO);
  IF _TMP_GT4274863_ENO THEN
      Zu_hoch := _TMP_GT4274863_OUT;
  END_IF;
  _TMP_EQ7315894_OUT := EQ(EN := TRUE, IN1 := Fuellstand, IN2 := 0, ENO => _TMP_EQ7315894_ENO);
  IF _TMP_EQ7315894_ENO THEN
      Leer := _TMP_EQ7315894_OUT;
  END_IF;
  H1_Warnung := Zu_hoch;
  _TMP_GT7405150_OUT := GT(EN := TRUE, IN1 := Fuellstand, IN2 := Grenze_hoch, ENO => _TMP_GT7405150_ENO);
  Vergleich_mit_EN := _TMP_GT7405150_ENO;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
