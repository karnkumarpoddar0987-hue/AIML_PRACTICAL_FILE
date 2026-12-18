/*
Q21. Handle uncertain reasoning using confidence values and
probability weights.
*/

rule_cf(EvidenceCF, RuleCF, CF) :-
    CF is EvidenceCF * RuleCF.

combine_cf(CF1, CF2, Combined) :-
    CF1 > 0, CF2 > 0, !,
    Combined is CF1 + CF2 * (1 - CF1).
combine_cf(CF1, CF2, Combined) :-
    CF1 < 0, CF2 < 0, !,
    Combined is CF1 + CF2 * (1 + CF1).
combine_cf(CF1, CF2, Combined) :-
    MinAbs is min(abs(CF1), abs(CF2)),
    Combined is (CF1 + CF2) / (1 - MinAbs).

main :-
    rule_cf(0.8, 0.7, CF1),
    rule_cf(0.9, 0.6, CF2),
    combine_cf(CF1, CF2, FinalCF),
    write('Combined Confidence Factor: '),
    write(FinalCF), nl.