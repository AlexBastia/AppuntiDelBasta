holds(on(a,b), s0).
holds(clear(a), s0).
holds(handempty, s0).


% ===== STACK =====

% precondition
pact(stack(X,Y),S):-
    holds(holding(X), S),
    holds(clear(Y), S).

% effects
holds(on(X,Y), do(stack(X,Y), S)).
holds(handempty, do(stack(X,Y), S)).
holds(clear(X), do(stack(X,Y), S)).

# frame effect
holds(F, do(stack(X,Y), S)):-
    holds(F,S), F\= holding(X), F\= clear(Y).

% ===== UNSTACK ======

% precondition

pact(unstack(X,Y), S):-
    holds(handempty, S), holds(clear(X), S), holds(on(X,Y), S).

% effects
holds(holding(X), do(unstack(X,Y), S)).
holds(clear(Y),do(unstack(X,Y), S)).

% frame effects
holds(F, do(unstack(X,Y), S)):-
    holds(F, S),
    F\=handempty,
    F\=clear(X),
    F\=on(X,Y).

% ===== REACHABILITY =====

poss(s0).

poss(do(A,S)) :-
    poss(S),
    pact(A,S).
