/*
Q27. Predict examination outcomes using attendance and internal assessment data.
*/

predict_exam(Attendance, InternalMarks, pass) :-
    Attendance >= 75,
    InternalMarks >= 18, !.
predict_exam(_, _, fail).

main :-
    predict_exam(82, 22, Result),
    write('Exam Outcome: '),
    write(Result), nl.