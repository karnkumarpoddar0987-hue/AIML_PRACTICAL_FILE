/*
Q14. Recommend elective courses based on student interests and skills.
*/

course(machine_learning, [ai, data, math], [python, statistics]).
course(web_dev, [web, design, apps], [html, css, javascript]).
course(cyber_security, [security, networks], [linux, networking]).
course(cloud_computing, [cloud, servers], [linux, python]).

recommend(Interests, Skills, Course) :-
    course(Course, ReqInt, ReqSkill),
    (   member(I, Interests), member(I, ReqInt)
    ;   member(S, Skills), member(S, ReqSkill)
    ).

main :-
    recommend([ai], [python], Course),
    write('Recommended Course: '),
    write(Course), nl.