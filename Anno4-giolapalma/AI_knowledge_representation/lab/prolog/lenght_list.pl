list_length([], N):- N is 0.
list_length([X|T],N):-
    list_length(T,M),
    N is M+1.
