PROGRAM main
  VAR
    F1_Motorschutz_ok AT %IX0.0 : BOOL;
    S3_Quittieren AT %IX0.1 : BOOL;
    H2_Stoerung AT %QX0.0 : BOOL;
  END_VAR
  VAR
    _TMP_R_TRIG5899556 : R_TRIG;
  END_VAR

  IF NOT(F1_Motorschutz_ok) THEN
    H2_Stoerung := TRUE; (*set*)
  END_IF;
  _TMP_R_TRIG5899556(CLK := S3_Quittieren);
  IF F1_Motorschutz_ok AND _TMP_R_TRIG5899556.Q THEN
    H2_Stoerung := FALSE; (*reset*)
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
  END_RESOURCE
END_CONFIGURATION
