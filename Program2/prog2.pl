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

% 2-to-4 decoder: exactly one of the four outputs turns on, picked by the two inputs A and B.
decoder_2to4(A, B, D0, D1, D2, D3) :-
    bit(A),
    bit(B),
    not(A, NotA),
    not(B, NotB),
    and(NotA, NotB, D0),
    and(NotA, B, D1),
    and(A, NotB, D2),
    and(A, B, D3).

% 2-input multiplexer: when S is 0 the output is I0, and when S is 1 the output is I1.
mux_2to1(I0, I1, S, Y) :-
    bit(I0),
    bit(I1),
    bit(S),
    not(S, NotS),
    and(I0, NotS, Pick0),
    and(I1, S, Pick1),
    or(Pick0, Pick1, Y).

% 4-input multiplexer: the two select bits S1 and S0 pick which of I0, I1, I2, I3 goes to the output.
mux_4to1(I0, I1, I2, I3, S1, S0, Y) :-
    bit(I0),
    bit(I1),
    bit(I2),
    bit(I3),
    bit(S1),
    bit(S0),
    not(S1, NotS1),
    not(S0, NotS0),
    and(NotS1, NotS0, Sel0),
    and(NotS1, S0, Sel1),
    and(S1, NotS0, Sel2),
    and(S1, S0, Sel3),
    and(I0, Sel0, Pick0),
    and(I1, Sel1, Pick1),
    and(I2, Sel2, Pick2),
    and(I3, Sel3, Pick3),
    or(Pick0, Pick1, Low),
    or(Pick2, Pick3, High),
    or(Low, High, Y).

% Print one row of the half-subtractor table, then fail so Prolog finds the next row.
half_subtractor_rows :-
    half_subtractor(A, B, Difference, Borrow),
    write(A), write(' '), write(B), write(' | '),
    write(Difference), write('          '), write(Borrow), nl,
    fail.

% Stop once every row has been printed.
half_subtractor_rows.

% Print the header and every row of the half-subtractor truth table.
half_subtractor_table :-
    write('A B | Difference Borrow'), nl,
    half_subtractor_rows.

% Print one row of the 1-to-2 decoder table, then fail so Prolog finds the next row.
decoder_1to2_rows :-
    decoder_1to2(A, D0, D1),
    write(A), write(' | '),
    write(D0), write('  '), write(D1), nl,
    fail.

% Stop once every row has been printed.
decoder_1to2_rows.

% Print the header and every row of the 1-to-2 decoder truth table.
decoder_1to2_table :-
    write('A | D0 D1'), nl,
    decoder_1to2_rows.

% Print one row of the 2-to-4 decoder table, then fail so Prolog finds the next row.
decoder_2to4_rows :-
    decoder_2to4(A, B, D0, D1, D2, D3),
    write(A), write(' '), write(B), write(' | '),
    write(D0), write('  '), write(D1), write('  '),
    write(D2), write('  '), write(D3), nl,
    fail.

% Stop once every row has been printed.
decoder_2to4_rows.

% Print the header and every row of the 2-to-4 decoder truth table.
decoder_2to4_table :-
    write('A B | D0 D1 D2 D3'), nl,
    decoder_2to4_rows.

% Print one row of the 2-input multiplexer table, then fail so Prolog finds the next row.
mux_2to1_rows :-
    mux_2to1(I0, I1, S, Y),
    write(I0), write('  '), write(I1), write('  '), write(S),
    write(' | '), write(Y), nl,
    fail.

% Stop once every row has been printed.
mux_2to1_rows.

% Print the header and every row of the 2-input multiplexer truth table.
mux_2to1_table :-
    write('I0 I1 S | Y'), nl,
    mux_2to1_rows.

% Print one row of the 4-input multiplexer table, then fail so Prolog finds the next row.
mux_4to1_rows :-
    mux_4to1(I0, I1, I2, I3, S1, S0, Y),
    write(I0), write('  '), write(I1), write('  '),
    write(I2), write('  '), write(I3), write('  '),
    write(S1), write('  '), write(S0),
    write('  | '), write(Y), nl,
    fail.

% Stop once every row has been printed.
mux_4to1_rows.

% Print the header and every row of the 4-input multiplexer truth table.
mux_4to1_table :-
    write('I0 I1 I2 I3 S1 S0 | Y'), nl,
    mux_4to1_rows.

% Show the user how to use each circuit.
show_instructions :-
    nl,
    write('=== Digital Circuits in Prolog ==='), nl,
    write('All inputs and outputs are 0 or 1. Use variables to see every row.'), nl,
    nl,
    write('Half-Subtractor:  half_subtractor(A, B, Difference, Borrow).'), nl,
    write('   Example: half_subtractor(0, 1, D, B).   Full table: half_subtractor_table.'), nl,
    nl,
    write('1-to-2 Decoder:   decoder_1to2(A, D0, D1).'), nl,
    write('   Example: decoder_1to2(1, D0, D1).       Full table: decoder_1to2_table.'), nl,
    nl,
    write('2-to-4 Decoder:   decoder_2to4(A, B, D0, D1, D2, D3).'), nl,
    write('   Example: decoder_2to4(1, 0, D0, D1, D2, D3).   Full table: decoder_2to4_table.'), nl,
    nl,
    write('2-Input MUX:      mux_2to1(I0, I1, S, Y).'), nl,
    write('   Example: mux_2to1(0, 1, 1, Y).          Full table: mux_2to1_table.'), nl,
    nl,
    write('4-Input MUX:      mux_4to1(I0, I1, I2, I3, S1, S0, Y).'), nl,
    write('   Example: mux_4to1(0, 0, 1, 0, 1, 0, Y). Full table: mux_4to1_table.'), nl,
    nl.
