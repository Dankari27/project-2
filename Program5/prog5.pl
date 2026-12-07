% This file uses clues from a dinner party to figure out who could have murdered Mr. Boddy.

% The four guests at the party.
guest(colonel_mustard).
guest(professor_plum).
guest(miss_scarlett).
guest(ms_green).

% The person who was killed.
victim(mr_boddy).

% Clue 1: Mr. Boddy was having an affair with Ms. Green.
affair(mr_boddy, ms_green).

% Clue 5: Miss Scarlett was also having an affair with Mr. Boddy (kept next to clue 1 so Prolog does not warn).
affair(miss_scarlett, mr_boddy).

% Clue 2: Professor Plum is married to Ms. Green.
married(professor_plum, ms_green).

% Clue 3: Mr. Boddy was very rich.
rich(mr_boddy).

% Clue 4: Colonel Mustard is very greedy.
greedy(colonel_mustard).

% Marriage goes both ways, so check the fact in either order (two rules instead of one looping rule).
spouse(Person1, Person2) :-
    married(Person1, Person2).
spouse(Person1, Person2) :-
    married(Person2, Person1).

% Affairs go both ways too, so check the fact in either order.
having_affair(Person1, Person2) :-
    affair(Person1, Person2).
having_affair(Person1, Person2) :-
    affair(Person2, Person1).

% Someone hates another person if that person is having an affair with their spouse.
hates(Hater, Other) :-
    spouse(Hater, Spouse),
    having_affair(Other, Spouse).

% Someone would kill for money if they are greedy, they are not rich, and the other person is rich.
greedy_motive(Killer, Other) :-
    greedy(Killer),
    not(rich(Killer)),
    rich(Other).

% A guest is a suspect if they hate the victim.
suspect(Person) :-
    victim(Victim),
    guest(Person),
    hates(Person, Victim).

% A guest is also a suspect if they would kill the victim for money.
suspect(Person) :-
    victim(Victim),
    guest(Person),
    greedy_motive(Person, Victim).

% Print one suspect, then fail so Prolog goes back and finds the next one.
show_suspects :-
    suspect(Person),
    write(Person),
    nl,
    fail.

% When there are no more suspects left to print, finish successfully.
show_suspects.

% TODO: Add one marked fact that leaves only one suspect.
