:- use_module(library(plunit)).
:- ensure_loaded('../slides/lists').
:- begin_tests(slide_lists).
test(member_all, all(X == [a,b,c])) :- member(X,[a,b,c]).
test(member_yes, nondet) :- member(b,[a,b,c]).
test(member_no, fail) :- member(z,[a,b,c]).
test(member_empty, fail) :- member(_,[]).
test(slide_example, L == [english,russian,spanish]) :- append([english,russian],[spanish],L).
test(append_splits, all(X-Y == [[]-[1,2], [1]-[2], [1,2]-[]])) :- append(X,Y,[1,2]).
test(append_random, forall(between(1,300,_))) :-
    random_list(A), random_list(B),
    append(A,B,C),
    lists:append(A,B,E), C == E.
:- end_tests(slide_lists).
random_list(L) :-
    random_between(0,20,N), length(L,N), maplist(random_between(-50,50),L).
