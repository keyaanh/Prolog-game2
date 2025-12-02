mergeSort([], []).

mergeSort([X], [X]).

mergeSort(L1, L2) :-
    split(L1, P1, P2),
    mergeSort(P1, S1),
    mergeSort(P2, S2),
    merge(S1, S2, L2).

split([], [], []).

split([X], [X], []).

split([X, Y | Rest], [X | P1], [Y | P2]) :-
    split(Rest, P1, P2).

merge([], L, L).
merge(L, [], L).

merge([X | Xs], [Y | Ys], [X | Rest]) :-
    X =< Y,
    merge(Xs, [Y | Ys], Rest).

merge([X | Xs], [Y | Ys], [Y | Rest]) :-
    X > Y,
    merge([X | Xs], Ys, Rest).