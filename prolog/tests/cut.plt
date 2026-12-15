:- use_module(library(plunit)).
:- ensure_loaded('../slides/cut').
:- begin_tests(cut).
test(zero_one_answer, all(R == [1])) :- f(0,R).
test(nonzero, forall((between(-100,100,X), X =\= 0))) :- findall(R, f(X,R), [5]).
% The slide calls this "the same as" the X>0 version. It is not quite:
test(differs_on_negatives, all(R == [5])) :- f(-3,R).
% the cut is only reached if the head f(0,1) matches, so this succeeds too
test(not_steadfast) :- f(0,5).
:- end_tests(cut).
