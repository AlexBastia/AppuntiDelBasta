% fatti
uomo(giovanni).
genitore(giovanni, marco).
genitore(marco, maria).
genitore(anna, maria).

% regole
nonno(X, Y) :- genitore(X, Z), genitore(Z, Y), uomo(X). 