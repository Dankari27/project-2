
% --- Basic game facts -----------------------------------------

game(catan).
game(ticket_to_ride).
game(pandemic).
game(codenames).
game(azul).
game(gloomhaven).
game(seven_wonders).
game(spirit_island).
game(king_of_tokyo).
game(splendor).

% players(Game, MinPlayers, MaxPlayers).
players(catan,            3, 4).
players(ticket_to_ride,   2, 5).
players(pandemic,         2, 4).
players(codenames,        4, 8).
players(azul,             2, 4).
players(gloomhaven,       1, 4).
players(seven_wonders,        3, 7).
players(spirit_island,    1, 4).
players(king_of_tokyo,    2, 6).
players(splendor,         2, 4).

% play_time(Game, Minutes).
play_time(catan,          90).
play_time(ticket_to_ride, 60).
play_time(pandemic,       45).
play_time(codenames,      15).
play_time(azul,           30).
play_time(gloomhaven,     180).
play_time(seven_wonders,      35).
play_time(spirit_island,  120).
play_time(king_of_tokyo,  30).
play_time(splendor,       30).

% complexity(Game, Level).
% Level ∈ {light, medium, heavy}.
complexity(catan,          medium).
complexity(ticket_to_ride, light).
complexity(pandemic,       medium).
complexity(codenames,      light).
complexity(azul,           light).
complexity(gloomhaven,     heavy).
complexity(seven_wonders,      medium).
complexity(spirit_island,  heavy).
complexity(king_of_tokyo,  light).
complexity(splendor,       light).

% theme(Game, Theme).
theme(catan,          trading).
theme(ticket_to_ride, trains).
theme(pandemic,       disease_fighting).
theme(codenames,      word_association).
theme(azul,           tiling).
theme(gloomhaven,     fantasy_combat).
theme(seven_wonders,      civilization).
theme(spirit_island,  anti_colonial_spirits).
theme(king_of_tokyo,  giant_monsters).
theme(splendor,       gem_trading).

% mechanic(Game, Mechanic).
mechanic(catan,          resource_management).
mechanic(ticket_to_ride, route_building).
mechanic(pandemic,       cooperative_hand_management).
mechanic(codenames,      team_word_game).
mechanic(azul,           pattern_building).
mechanic(gloomhaven,     campaign_dungeon_crawl).
mechanic(seven_wonders,      card_drafting).
mechanic(spirit_island,  complex_spirit_powers).
mechanic(king_of_tokyo,  press_your_luck).
mechanic(splendor,       engine_building).

% cooperative(Game, yes/no).
cooperative(catan,          no).
cooperative(ticket_to_ride, no).
cooperative(pandemic,       yes).
cooperative(codenames,      no).
cooperative(azul,           no).
cooperative(gloomhaven,     yes).
cooperative(seven_wonders,      no).
cooperative(spirit_island,  yes).
cooperative(king_of_tokyo,  no).
cooperative(splendor,       no).