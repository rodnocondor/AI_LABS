conc([], AL, AL).
conc(AL, BL, CL):-
    AL = [HAL | TAL],
    conc(TAL, BL, TCL),
    CL = [HAL | TCL].

in(R, [R | T]).
in(R, [H | T]) :- in(R, T).

issubl(LST, []).
issubl(LST, SUB) :-
    SUB = [SH | ST],
    in(SH, LST),
    issubl(LST, ST).
