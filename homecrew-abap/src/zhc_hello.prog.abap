REPORT zhc_hello.

DATA(customer) = `Mr Tan`.
DATA(trade) = `plumbing`.

WRITE / |{ customer } booked a { trade } job.|.
