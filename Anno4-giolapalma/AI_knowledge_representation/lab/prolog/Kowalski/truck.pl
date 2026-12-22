connected(milano,bologna).
connected(bologna,roma).

holds(in(carico1,carrello1),s0).
holds(at(carrello1,milano),s0).

% === DRIVE(T,L1,L2) ====

%precondition
pact(drive(T,L1,L2), S):-
    holds(at(T, L1),S), connected(L1,L2).

%effects
holds(at(T, L2), do(drive(T,L1,L2), S)).

%frame effects
holds(F, do(drive(T,L1,L2), S)):-
    holds(F, S), F\=at(T, L1).

% UNLOAD(O,T,L)

%precondition
pact(unload(O,T,L), S):-
    holds(at(T, L),S),holds(in(O, T),S).

%effects
holds(at(O, L), do(unload(O,T,L), S)).

%frame effect
holds(F, do(unload(O,T,L), S)):-
    holds(F,S),F\=(in(O, T)).

poss(s0).

poss(do(A,S)):-
    poss(S),
    pact(A,S).


