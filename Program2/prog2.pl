% This file models basic logic gates and simple digital circuits using 0s and 1s.

% Print the usage instructions as soon as the file is loaded.
:- initialization(show_instructions).

% A bit can only be 0 or 1.
bit(0).
bit(1).

% NOT gate: flips the input.
not(0, 1).
not(1, 0).

% AND gate: output is 1 only when both inputs are 1.
and(0, 0, 0).
and(0, 1, 0).
and(1, 0, 0).
and(1, 1, 1).

% OR gate: output is 1 when at least one input is 1.
or(0, 0, 0).
or(0, 1, 1).
or(1, 0, 1).
or(1, 1, 1).

% XOR gate: output is 1 when the inputs are different.
xor(0, 0, 0).
xor(0, 1, 1).
xor(1, 0, 1).
xor(1, 1, 0).

% Half-subtractor: Difference is A XOR B, and Borrow is (NOT A) AND B.
half_subtractor(A, B, Difference, Borrow) :-
    bit(A),
    bit(B),
    xor(A, B, Difference),
    not(A, NotA),
    and(NotA, B, Borrow).

% 1-to-2 decoder: output D0 is on when A is 0, and output D1 is on when A is 1.
decoder_1to2(A, D0, D1) :-
    bit(A),
    not(A, D0),
    D1 = A.

% Print every row of the half-subtractor truth table.
half_subtractor_table :-
    writeln('A B | Difference Borrow'),
    forall(half_subtractor(A, B, D, Bo),
           format("~w ~w | ~w          ~w~n", [A, B, D, Bo])).

% Print every row of the 1-to-2 decoder truth table.
decoder_1to2_table :-
    writeln('A | D0 D1'),
    forall(decoder_1to2(A, D0, D1),
           format("~w | ~w  ~w~n", [A, D0, D1])).

% Show the user how to use each circuit.
show_instructions :-
    nl,
    writeln('=== Digital Circuits in Prolog ==='),
    writeln('All inputs and outputs are 0 or 1. Use variables to see every row.'),
    nl,
    writeln('Half-Subtractor:  half_subtractor(A, B, Difference, Borrow).'),
    writeln('   Example: half_subtractor(0, 1, D, B).   Full table: half_subtractor_table.'),
    nl,
    writeln('1-to-2 Decoder:   decoder_1to2(A, D0, D1).'),
    writeln('   Example: decoder_1to2(1, D0, D1).       Full table: decoder_1to2_table.'),
    nl.
