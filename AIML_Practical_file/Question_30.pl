/*
Q30. Implement a rule-based/distance-based classifier for loan approval
and evaluate it with precision, recall, and F1-score.
*/

approve_loan(IncomeLakhs, CreditScore, 1) :-
    IncomeLakhs >= 6,
    CreditScore >= 720, !.
approve_loan(_, _, 0).

metrics(TP, FP, FN, Precision, Recall, F1) :-
    Precision is TP / (TP + FP),
    Recall is TP / (TP + FN),
    F1 is 2 * (Precision * Recall) / (Precision + Recall).

main :-
    approve_loan(8, 780, Pred),
    metrics(4, 1, 1, P, R, F1),
    write('Loan Approved (1/0): '), write(Pred), nl,
    write('Precision: '), write(P), nl,
    write('Recall: '), write(R), nl,
    write('F1-Score: '), write(F1), nl.