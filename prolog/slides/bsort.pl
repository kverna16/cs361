% Slide: cut, example 2 (bubble sort).
bsort(L,S) :-
    append(U,[A,B|V],L),
    B<A,
    !,
    append(U,[B,A|V],M),
    bsort(M,S).
bsort(L,L).
