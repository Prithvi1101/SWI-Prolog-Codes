minimum_list([X], X).
minimum_list([H|T], Minimum) :-
    minimum_list(T, Min),
    Minimum is min(H, Min).


maximum_list([X], X).
maximum_list([H|T], Maximum) :-
    maximum_list(T, Max),
    Maximum is max(H, Max).
