/*
Q13. Represent the classic AI Blocks World Problem and check the
validity of stacking states (on, clear, on_table).
*/

block(a).
block(b).
block(c).

on(a, b).
on(b, c).
on_table(c).

clear(X) :-
    block(X),
    \+ on(_, X).

valid_on(X, Y) :-
    on(X, Y),
    X \= Y,
    block(X),
    block(Y).

valid_state(X) :-
    on_table(X),
    \+ on(X, _).
valid_state(X) :-
    on(X, Y),
    valid_on(X, Y),
    \+ on_table(X).

main :-
    clear(C),
    write('Clear Block: '), write(C), nl,
    valid_state(a),
    write('State of a is valid'), nl.