% This file checks if you can fly from one city to another using one or more flights.

% Each fact means there is a direct one-way flight from the first city to the second.
direct(fresno, seattle).
direct(fresno, albany).
direct(fresno, boston).
direct(seattle, omaha).
direct(seattle, dallas).
direct(omaha, albany).
direct(omaha, atlanta).
direct(albany, seattle).
direct(albany, dallas).
direct(dallas, seattle).
direct(dallas, albany).
direct(atlanta, dallas).
direct(atlanta, albany).
direct(atlanta, boston).

% There is a route if we can get from From to To without visiting a city twice.
flight(From, To) :-
    route(From, To, [From]),
    !.

% A direct flight counts as a route.
route(From, To, _) :-
    direct(From, To).

% Otherwise, fly to a new city we have not been to yet and keep going from there.
route(From, To, Visited) :-
    direct(From, Next),
    \+ member(Next, Visited),
    route(Next, To, [Next | Visited]).
