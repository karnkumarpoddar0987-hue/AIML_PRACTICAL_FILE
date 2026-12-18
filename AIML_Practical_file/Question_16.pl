/*
Q16. Represent knowledge using a Semantic Network and infer new
facts using Forward Chaining.
*/

is_a(dog, mammal).
is_a(mammal, animal).
is_a(sparrow, bird).
is_a(bird, animal).

has(dog, tail).
has(mammal, warm_blood).
can(animal, breathe).
can(bird, fly).

infer_is_a(X, Z) :- is_a(X, Z).
infer_is_a(X, Z) :- is_a(X, Y), infer_is_a(Y, Z).

infer_has(X, P) :- has(X, P).
infer_has(X, P) :- infer_is_a(X, Y), has(Y, P).

infer_can(X, A) :- can(X, A).
infer_can(X, A) :- infer_is_a(X, Y), can(Y, A).

main :-
    infer_can(dog, A),
    write('Dog can: '),
    write(A), nl.