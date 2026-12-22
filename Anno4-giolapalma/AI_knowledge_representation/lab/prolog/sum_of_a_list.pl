list_sum([], S):- S is 0.
list_sum([X|T], S)
    :-
    list_sum(T, R),
    S is R + X.
