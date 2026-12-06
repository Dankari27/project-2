% This file finds cooperative games that are heavy and take 120 minutes or more.

% Load the game facts from games.pl in this same folder.
:- ensure_loaded(games).

% A game is a cooperative epic if it is cooperative, heavy, and takes 120 minutes or more.
cooperative_epic(Game, Minutes) :-
    cooperative(Game, yes),
    complexity(Game, heavy),
    play_time(Game, Minutes),
    Minutes >= 120.

% Print one cooperative epic, then fail so Prolog goes back and finds the next one.
show_cooperative_epics :-
    cooperative_epic(Game, Minutes),
    write(Game),
    write(' ('),
    write(Minutes),
    write(' minutes)'),
    nl,
    fail.

% When there are no more games left to print, finish successfully.
show_cooperative_epics.
