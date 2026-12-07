% This file is a small database of Towson courses that you can ask questions about.

% Each fact is: course(Name, location(Building, Room), time(Day, StartTime), instructor(LastName)).
course(cosc455, location(yr7800, 204), time(t, 1100), instructor(dehlinger)).
course(cosc455, location(yr7800, 402), time(r, 1100), instructor(dehlinger)).
course(cosc612, location(yr7800, 125), time(w, 1900), instructor(sai)).
course(cosc465, location(yr7800, 202), time(t, 1230), instructor(mallik)).
course(cosc465, location(yr7800, 202), time(r, 1230), instructor(mallik)).
course(cosc439, location(yr7800, 401), time(m, 1900), instructor(sajid)).
course(cosc578, location(yr7800, 202), time(m, 1900), instructor(zimand)).
course(cosc175, location(yr7800, 205), time(t, 1100), instructor(conover)).
course(cosc175, location(yr7800, 205), time(r, 1100), instructor(conover)).
course(cosc236, location(yr7800, 204), time(m, 1100), instructor(chakraborty)).
course(cosc236, location(yr7800, 204), time(w, 1100), instructor(chakraborty)).
course(cosc336, location(yr7800, 402), time(t, 930), instructor(tang)).
course(cosc336, location(yr7800, 402), time(r, 930), instructor(tang)).
course(cosc417, location(yr7800, 401), time(m, 1400), instructor(zimand)).
course(cosc417, location(yr7800, 401), time(w, 1400), instructor(zimand)).
course(cosc418, location(yr7800, 202), time(t, 1400), instructor(wang)).
course(cosc418, location(yr7800, 202), time(r, 1400), instructor(wang)).
course(cosc412, location(yr7800, 125), time(t, 1900), instructor(deng)).
course(cosc412, location(yr7800, 125), time(r, 1900), instructor(deng)).

% True if the instructor teaches a class at the given time.
is_teaching(LastName, Period) :-
    course(_Course, _Location, Period, instructor(LastName)).

% True if the course is taught by the instructor, and distinct makes each pair show up only once.
is_instructor(LastName, Course) :-
    distinct(teaches(LastName, Course),
             course(Course, _Location, _Time, instructor(LastName))).

% True if the instructor is in the given location on the given day and hour.
is_busy(LastName, Days, Hour, Location) :-
    course(_Course, Location, time(Days, Hour), instructor(LastName)).

% Two instructors cannot meet at a time if the first one is teaching then.
cannot_meet(Time, Instructor1, _Instructor2) :-
    is_teaching(Instructor1, Time).

% They also cannot meet if only the second one is teaching then (so the same time is not listed twice).
cannot_meet(Time, Instructor1, Instructor2) :-
    is_teaching(Instructor2, Time),
    \+ is_teaching(Instructor1, Time).

% Two different courses conflict if they meet on the same day at the same start time, and distinct lists each pair once.
schedule_conflict(Course1, Course2) :-
    distinct(Course1-Course2,
             ( course(Course1, _Location1, time(Day, Start), _Instructor1),
               course(Course2, _Location2, time(Day, Start), _Instructor2),
               Course1 \= Course2 )).
