% This file works out which store Homer bought each gift at and the order he visited the stores.

% the four stores homer went to.
store(leftorium).
store(sprawl_mart).
store(try_n_save).
store(king_toots).

% The four gifts Homer bought.
gift(green_dress).
gift(saxophone_book).
gift(slingshot).
gift(pacifier).

% A solution is a list of four stops in the order Homer made them
solve(Stops) :-
    Stops = [stop(Store1, Gift1), stop(Store2, Gift2), stop(Store3, Gift3), stop(Store4, Gift4)],
    % Every store is used exactly once, in some order.
    findall(Store, store(Store), Stores),
    permutation(Stores, [Store1, Store2, Store3, Store4]),
    % Every gift is bought exactly once, in some order.
    findall(Gift, gift(Gift), Gifts),
    permutation(Gifts, [Gift1, Gift2, Gift3, Gift4]),
    % Clue 1: He bought the saxophone book at King Toots.
    member(stop(king_toots, saxophone_book), Stops),
    %clue 3: The Leftorium was his second stop.
    Store2 = leftorium,
    % Clue 2: The store right after the slingshot was not Sprawl-Mart.
    \+ nextto(stop(_, slingshot), stop(sprawl_mart, _), Stops),
    % Clue 4: Two stops after Try-N-Save, he bought the pacifier.
    append(_, [stop(try_n_save, _), _, stop(_, pacifier) | _], Stops).

%Prints each stop on its own line with its number
show_stops([], _).
show_stops([stop(Store, Gift) | Rest], Number) :-
    write('Stop '), write(Number), write(': '),
    write(Gift), write(' at '), write(Store), nl,
    NextNumber is Number + 1,
    show_stops(Rest, NextNumber).

% Print every answer that fits all the clues
show_solution :-
    solve(Stops),
    show_stops(Stops, 1),
    nl,
    fail.
show_solution.
