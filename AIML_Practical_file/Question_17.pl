/*
Q17. Create a Legal Eligibility Checker using rule-based reasoning.
*/

eligible_voting(Age, Citizen) :- Age >= 18, Citizen == yes.
eligible_driving_gearless(Age) :- Age >= 16.
eligible_driving_full(Age, TestPassed) :- Age >= 18, TestPassed == yes.
eligible_employment(Age) :- Age >= 18.

main :-
    (eligible_voting(20, yes) ->
        write('Voting: Eligible')
    ;   write('Voting: Not Eligible')
    ), nl.