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

% There is a flight route if we can find one path, and once finds just the first path so we get a single true.
flight(From, To) :-
    once(route(From, To, [From])).

% A direct flight counts as a route.
route(From, To, _Visited) :-
    direct(From, To).

% Otherwise, fly to a city we have not been to yet and keep going from there.
route(From, To, Visited) :-
    direct(From, Next),
    not(member(Next, Visited)),
    append(Visited, [Next], NewVisited),
    route(Next, To, NewVisited).
