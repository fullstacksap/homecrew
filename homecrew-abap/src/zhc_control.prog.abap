REPORT zhc_control.

DATA(trade) = `AIRCON`.
DATA(hours) = 5.

IF hours > 8.
  WRITE / `Two-day job`.
ELSEIF hours > 4.
  WRITE / `Full-day job`.
ELSE.
  WRITE / `Half-day job`.
ENDIF.

CASE trade.
  WHEN `AIRCON`.
    WRITE / `Send Kumar`.
  WHEN `PLUMBING` OR `CLEANING`.
    WRITE / `Send Faizal`.
  WHEN OTHERS.
    WRITE / `Ask the dispatcher`.
ENDCASE.

DATA(rate) = SWITCH i( trade WHEN `AIRCON` THEN 90 WHEN `PLUMBING` THEN 80 ELSE 60 ).
DATA(size) = COND string( WHEN hours > 8 THEN `large` WHEN hours > 4 THEN `medium` ELSE `small` ).
WRITE / |{ size } job, { hours } hours at { rate }: { hours * rate }|.

DO 3 TIMES.
  WRITE / |Reminder { sy-index }|.
ENDDO.

DATA(left) = hours.
WHILE left > 0.
  left = left - 2.
ENDWHILE.
WRITE / |Left after the loop: { left }|.
