PROGRAM main
  VAR
    rising : BOOL := TRUE;
  END_VAR
  VAR_EXTERNAL
    temp : INT;
  END_VAR


IF rising THEN
  temp := temp + 1;
ELSE
  temp := temp - 1;
END_IF;

IF temp >= 80 THEN rising := FALSE; END_IF;
IF temp <= 20 THEN rising := TRUE; END_IF;

END_PROGRAM