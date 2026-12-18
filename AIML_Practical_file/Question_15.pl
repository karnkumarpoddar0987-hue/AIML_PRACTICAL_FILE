/*
Q15. Apply the Resolution Principle and Unification to prove a
theorem in First Order Logic.
*/

human(socrates).
mortal(X) :- human(X).

prove_mortal(X) :- mortal(X).

main :-
    (prove_mortal(socrates) ->
        write('Theorem Proved: Socrates is mortal')
    ;   write('Cannot prove')
    ), nl.