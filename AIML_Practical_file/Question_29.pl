/*
Q29. Calculate the accuracy of a classifier using a confusion matrix
(TP, TN, FP, FN) and display the accuracy percentage.
*/

accuracy_cm(TP, TN, FP, FN, AccPercent) :-
    Total is TP + TN + FP + FN,
    AccPercent is ((TP + TN) / Total) * 100.

main :-
    accuracy_cm(45, 40, 5, 10, Acc),
    write('Accuracy (%): '),
    write(Acc), nl.