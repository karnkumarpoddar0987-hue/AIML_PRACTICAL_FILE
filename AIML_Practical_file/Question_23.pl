/*
Q23. Implement a 3x3 Tic-Tac-Toe game-playing agent using Min-Max
game-tree heuristics.
*/

win_line(Board, Winner) :-
    Lines = [
        [1,2,3], [4,5,6], [7,8,9],
        [1,4,7], [2,5,8], [3,6,9],
        [1,5,9], [3,5,7]
    ],
    member([A,B,C], Lines),
    nth1(A, Board, Winner),
    nth1(B, Board, Winner),
    nth1(C, Board, Winner),
    Winner \= empty.

board_score(Board, 1)  :- win_line(Board, x), !.
board_score(Board, -1) :- win_line(Board, o), !.
board_score(_, 0).

main :-
    Board = [x, x, x, o, o, empty, empty, empty, empty],
    board_score(Board, Score),
    write('Tic-Tac-Toe Board Score: '),
    write(Score), nl.