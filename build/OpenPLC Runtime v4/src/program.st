TYPE
  GVL_TYPE : STRUCT
    temp : INT := 20;
    high_alarm : BOOL := FALSE;
  END_STRUCT;
END_TYPE

PROGRAM main
  VAR_EXTERNAL
    temp : INT;
  END_VAR
  VAR
    rising : BOOL := TRUE;
  END_VAR

  IF rising THEN
    temp := temp + 1;
  ELSE
    temp := temp - 1;
  END_IF;

  IF temp >= 80 THEN rising := FALSE; END_IF;
  IF temp <= 20 THEN rising := TRUE; END_IF;
END_PROGRAM

PROGRAM alarm_check
  VAR_EXTERNAL
    temp : INT;
    high_alarm : BOOL;
  END_VAR
  VAR
    _TMP_GT6941855_ENO : BOOL;
    _TMP_GT6941855_OUT : BOOL;
  END_VAR

  _TMP_GT6941855_OUT := GT(EN := TRUE, IN1 := temp, IN2 := 70, ENO => _TMP_GT6941855_ENO);
  high_alarm := _TMP_GT6941855_OUT;
END_PROGRAM


CONFIGURATION Config0
  VAR_GLOBAL
    temp AT %QW0 : INT;
    high_alarm AT %QX0.0 : BOOL;
    GVL : GVL_TYPE;
  END_VAR

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 1);
    PROGRAM instance0 WITH task0 : main;
    PROGRAM instance1 WITH task0 : alarm_check;
  END_RESOURCE
END_CONFIGURATION
