compress([], R) :- R = [].
compress([X], R) :- R = [X].
compress([X|[X|T]], R):- compress([X | T], R).
compress([X|[Y|T]], R)
    :-
    X \= Y,
    compress([Y|T], M),
    R = [X|M].

