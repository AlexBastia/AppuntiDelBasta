max_number(A, B, Max)
:- A>= B, Max = A. 
max_number(A, B, Max)
:- B> A, Max = B.
