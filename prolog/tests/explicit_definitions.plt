:- use_module(library(plunit)).
:- ensure_loaded('../slides/explicit_definitions').
:- begin_tests(explicit_definitions).
test(f_zero, all(R == [1])) :- f(0,R).
test(f_positive, forall(between(1,200,X))) :- findall(R, f(X,R), [5]).
test(f_negative_not_covered, fail) :- f(-1,_).
test(g_doubles, forall(between(-200,200,X))) :- g(X,Y), Y =:= X+X.
test(g_float, Y =:= 5.0) :- g(2.5,Y).
test(g_unbound_input, error(instantiation_error)) :- g(_,4).
:- end_tests(explicit_definitions).
