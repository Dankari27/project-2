# COSC 455 Project 3 

This project has six Prolog programs, each in its own folder inside `Programs`. The written answers are in `COSC455_Project3_2026_Submission.docx`.

## Folder Layout

```
Project3/
  COSC455_Project3_2026_Submission.docx   Written answers
  README.md                               This file
  Programs/
    Program1/  prog1.pl, games.pl, screenshots/
    Program2/  prog2.pl, screenshots/
    Program3/  prog3.pl, Prog3b.java, prog3b.jar, screenshots/
    Program4/  prog4.pl, screenshots/
    Program5/  prog5.pl, screenshots/
    Program6/  prog6.pl, screenshots/
```

## Dependencies

- SWI-Prolog (https://www.swi-prolog.org/)
- Java 8 or newer (only for the Program 3 jar)

## How to Run

1. Open a terminal in that program's folder
2. Start SWI Prolog with the file, for example: `swipl prog1.pl`
3. Type a query at the `?-` prompt, ending with a period, and press Enter.
4. Press `;` to see the next answer, or Enter to stop.
5. Type `halt.` to quit.

## Program 1 (Games)

Run from `Programs/Program1`. It loads `games.pl` on its own, so keep both files in the same folder.

```
?- party_game(Game).
?- quick_two_player(Game).
?- thematic_match(Game1, Game2).
?- cooperative_epic(Game, Minutes).
?- recommend(4, 60, light, Game).
```


## Program 2 (Digital Circuits)

Run from `Programs/Program2`. Give 0s and 1s for one row, or variables for every row.

```
?- half_subtractor(0, 1, Difference, Borrow).
?- decoder_1to2(A, D0, D1).
?- decoder_2to4(A, B, D0, D1, D2, D3).
?- mux_2to1(I0, I1, S, Y).
?- mux_4to1(I0, I1, I2, I3, S1, S0, Y).
```

To print a full truth table:
`half_subtractor_table.`, `decoder_1to2_table.`, `decoder_2to4_table.`, `mux_2to1_table.`, or `mux_4to1_table.`

## Program 3 (Flight Routes)

Run from `Programs/Program3`.

Prolog version:

```
?- flight(fresno, omaha).
?- flight(omaha, fresno).
```

Java version:

```
java -jar prog3b.jar fresno omaha
java -jar prog3b.jar omaha fresno
```

## Program 4 (Course Database)

Run from `Programs/Program4`.

```
?- is_teaching(dehlinger, Period).
?- is_instructor(WhoIs, cosc455).
?- is_busy(WhoIs, t, 1100, location(yr7800, 205)).
?- cannot_meet(time(t, 1100), dehlinger, sai).
?- schedule_conflict(cosc612, cosc455).
```

To test with a different set of courses, replace the `course(...)` content at the top of `prog4.pl`.

## Program 5 (Murder Mystery)

Run from `Programs/Program5`.

```
?- suspect(Person).
?- show_suspects.
```

Remove the `rich(colonel_mustard).` line under `% ADDED FACT` in `prog5.pl` to see both original suspects.

## Program 6 (Drunk Homer)

Run from `Programs/Program6`.

```
?- show_solution.
?- solve(Stops).
```

## Screenshots

Each program folder has a `screenshots` folder showing example output for its queries.
