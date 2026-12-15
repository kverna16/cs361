:- use_module(library(plunit)).
:- ensure_loaded('../slides/resolution').
:- begin_tests(resolution).
test(no_grandchild_yet, fail) :- g(john,_).
test(after_adding_fact, [setup(assertz(user:p(jim,ann))), cleanup(retract(user:p(jim,ann))),
                         all(Z == [ann])]) :- g(john,Z).
:- end_tests(resolution).
