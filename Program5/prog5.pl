% This file uses clues from a dinner party to figure out who could have murdered mr. boddy

%the four guests at the party.
guest(colonel_mustard).
guest(professor_plum).
guest(miss_scarlett).
guest(ms_green).

%The person who was killed.
victim(mr_boddy).

% Clue 1: Mr. Boddy was having an affair with ms green
affair(mr_boddy, ms_green).

% clue 5: Miss Scarlett was also having an affair with mr. Boddy
affair(miss_scarlett, mr_boddy).

% clue 2: Professor Plum is married to ms Green
married(professor_plum, ms_green).

% clue 3: Boddy was very rich
rich(mr_boddy).

% ADDED FACT: Colonel Mustard is also rich so greed is no longer a motive and Professor Plum is the only suspect
rich(colonel_mustard).

% Clue 4: Colonel Mustard is very greedy
greedy(colonel_mustard).

%marriage goes both ways so check it in either order without going in circles.
spouse(Person1, Person2) :-
    married(Person1, Person2).
spouse(Person1, Person2) :-
    married(Person2, Person1).

% Affairs go both ways too, so check it in either order.
having_affair(Person1, Person2) :-
    affair(Person1, Person2).
having_affair(Person1, Person2) :-
    affair(Person2, Person1).

% Someone hates another person if that person is having an affair with their spouse
hates(Hater, Other) :-
    spouse(Hater, Spouse),
    having_affair(Other, Spouse).

%someone would kill for money if they are greedy they are not rich, and the other person is rich
greedy_motive(Killer, Other) :-
    greedy(Killer),
    not(rich(Killer)),
    rich(Other).

%A guest is a suspect if they hate the victim.
suspect(Person) :-
    victim(Victim),
    guest(Person),
    hates(Person, Victim).

% A guest is also a suspect if they would kill the victim for money
suspect(Person) :-
    victim(Victim),
    guest(Person),
    greedy_motive(Person, Victim).

%Print every suspect.
show_suspects :-
    suspect(Person),
    write(Person),
    nl,
    fail.

% finish once every suspect has been printed.
show_suspects.
