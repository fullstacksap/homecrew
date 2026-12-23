REPORT zhc_types.

DATA hours    TYPE i VALUE 7.
DATA price    TYPE p LENGTH 9 DECIMALS 2 VALUE '180.00'.
DATA currency TYPE c LENGTH 3 VALUE 'MYR'.
DATA booking  TYPE n LENGTH 6.
DATA due      TYPE d VALUE '20261228'.
DATA note     TYPE string VALUE `Pipe under the sink`.

booking = '42'.
WRITE / |Booking { booking }: { note }|.
WRITE / |Price   { price } { currency }|.
WRITE / |Due     { due DATE = ISO }|.

due = due + 7.
WRITE / |+7 days { due DATE = ISO }|.

DATA half TYPE i.
half = hours / 2.
WRITE / |7 / 2 in an integer: { half }|.

DATA exact TYPE p LENGTH 5 DECIMALS 2.
exact = hours / 2.
WRITE / |7 / 2 in a packed number: { exact }|.
WRITE / |DIV and MOD: { hours DIV 2 } and { hours MOD 2 }|.

currency = 'RINGGIT'.
WRITE / |A 3-character field after 'RINGGIT': { currency }|.
