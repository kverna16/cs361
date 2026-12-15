:- use_module(library(plunit)).
:- ensure_loaded('../exercises/lists').
random_list(L) :-
    random_between(0,20,N), length(L,N), maplist(random_between(-10,10),L).
:- begin_tests(exercises17_19).
test(member_all, all(X == [1,2,3])) :- member(X,[1,2,3]).
test(member_no, fail) :- member(4,[1,2,3]).
test(double, all(D == [[2,4,6]])) :- doubleAll([1,2,3],D).
test(double_empty, all(D == [[]])) :- doubleAll([],D).
test(append_backwards, all(X-Y == [[]-[a], [a]-[]])) :- my_append(X,Y,[a]).
test(reverse, R == [c,b,a]) :- my_reverse([a,b,c],R).
test(sort_removes_duplicates, all(S == [[1,2,3]])) :- my_sort([3,1,2,3,1],S).
test(random_against_builtins, [nondet, forall(between(1,500,_))]) :-
    random_list(A), random_list(B),
    my_append(A,B,C),  lists:append(A,B,C2), C == C2,
    my_length(C,N),    length(C,N2),         N == N2,
    my_reverse(C,R),   reverse(C,R2),        R == R2,
    my_sort(C,S),      sort(C,S2),           S == S2,
    doubleAll(C,D),    maplist([X,Y]>>(Y is 2*X), C, D2), D == D2.
:- end_tests(exercises17_19).
