% This file finds cooperative games that are heavy and take 120 minutes or more.

% Load the game facts from games.pl in this same folder.
:- ensure_loaded(games).

% A game is a cooperative epic if it is cooperative, heavy, and takes 120 minutes or more.
cooperative_epic(Game, Minutes) :-
    cooperative(Game, yes),
    complexity(Game, heavy),
    play_time(Game, Minutes),
    Minutes >= 120.

% Print every cooperative epic with its play time.
show_cooperative_epics :-
    forall(cooperative_epic(Game, Minutes),
           format("~w (~w minutes)~n", [Game, Minutes])).
