:- use_module(library(plunit)).
:- ensure_loaded('../exercises/functions').
:- begin_tests(exercise15).
test(one, all(R == [1])) :- f(1,R).
test(others, forall((between(-100,100,X), X =\= 1))) :- findall(R, f(X,R), [5]).
test(wrong_value_for_one, fail) :- f(1,5).
:- end_tests(exercise15).
:- begin_tests(exercise16).
test(zero, all(S == [0])) :- sumN(0,S).
test(hundred, S == 5050) :- sumN_formula(100,S).
test(versions_agree, forall(between(0,500,N))) :-
    findall(S, sumN(N,S), [A]), sumN_formula(N,B), A == B,
    numlist_sum(N,C), A == C.
test(negative_recursive, fail) :- sumN(-1,_).
test(negative_formula, fail) :- sumN_formula(-1,_).
:- end_tests(exercise16).
numlist_sum(0,0) :- !.
numlist_sum(N,S) :- numlist(1,N,L), sum_list(L,S).
