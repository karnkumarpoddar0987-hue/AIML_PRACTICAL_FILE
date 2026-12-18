/*
Q18. Build a rule-based Expert System for Fault Diagnosis using
IF-THEN production rules.
*/

diagnose(Symptoms, 'Battery dead or loose terminals') :-
    member(engine_wont_start, Symptoms),
    member(no_lights, Symptoms).
diagnose(Symptoms, 'Starter motor or weak battery') :-
    member(engine_wont_start, Symptoms),
    member(clicking_sound, Symptoms).
diagnose(Symptoms, 'Coolant leak or radiator issue') :-
    member(overheating, Symptoms),
    member(coolant_low, Symptoms).
diagnose(Symptoms, 'Worn brake pads') :-
    member(squeaking_brakes, Symptoms).
diagnose(_, 'Check with mechanic').

main :-
    diagnose([squeaking_brakes], Result),
    write('Diagnosis: '),
    write(Result), nl.