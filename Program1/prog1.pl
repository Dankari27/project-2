% This file asks questions about the games in games.pl, like which games are good for parties or for two players.

% Load the game facts from games.pl in this same folder.
:- ensure_loaded(games).

% A game is a party game if it allows 5 or more players, is light, and takes 30 minutes or less.
party_game(Game) :-
    players(Game, _Min, Max),
    Max >= 5,
    complexity(Game, light),
    play_time(Game, Minutes),
    Minutes =< 30.

% A game is a quick two-player game if 2 people can play it and it takes 30 minutes or less.
quick_two_player(Game) :-
    players(Game, Min, Max),
    Min =< 2,
    Max >= 2,
    play_time(Game, Minutes),
    Minutes =< 30.

% Two different games share something if they have the same theme.
shares_something(Game1, Game2) :-
    theme(Game1, Theme),
    theme(Game2, Theme).

% Two different games also share something if they have the same mechanic.
shares_something(Game1, Game2) :-
    mechanic(Game1, Mechanic),
    mechanic(Game2, Mechanic).

% A thematic match is a pair of different games that share a theme or mechanic, listed once in alphabetical order.
thematic_match(Game1, Game2) :-
    distinct(Game1-Game2,
             ( game(Game1),
               game(Game2),
               Game1 @< Game2,
               shares_something(Game1, Game2) )).

% A game is a cooperative epic if it is cooperative, heavy, and takes 120 minutes or more.
cooperative_epic(Game, Minutes) :-
    cooperative(Game, yes),
    complexity(Game, heavy),
    play_time(Game, Minutes),
    Minutes >= 120.

% Recommend a game that fits the number of players, takes no longer than the given time, and has the given complexity.
recommend(Players, MaxMinutes, Level, Game) :-
    players(Game, Min, Max),
    Players >= Min,
    Players =< Max,
    play_time(Game, Minutes),
    Minutes =< MaxMinutes,
    complexity(Game, Level).

% Print every party game, then finish.
show_party_games :-
    party_game(Game),
    write(Game), nl,
    fail.
show_party_games.

% Print every quick two-player game, then finish.
show_quick_two_player :-
    quick_two_player(Game),
    write(Game), nl,
    fail.
show_quick_two_player.

% Print every thematic match, or a message if there are none.
show_thematic_matches :-
    \+ thematic_match(_, _),
    write('No two games share a theme or mechanic.'), nl.
show_thematic_matches :-
    thematic_match(Game1, Game2),
    write(Game1), write(' and '), write(Game2), nl,
    fail.
show_thematic_matches.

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

% Print every game recommended for the given players, time, and complexity, then finish.
show_recommendations(Players, MaxMinutes, Level) :-
    recommend(Players, MaxMinutes, Level, Game),
    write(Game), nl,
    fail.
show_recommendations(_, _, _).
