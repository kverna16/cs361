:- use_module(library(plunit)).
:- ensure_loaded('../slides/propositional').
:- ensure_loaded('../slides/aristotle').
:- ensure_loaded('../slides/royal_family').
:- begin_tests(propositional).
test(goal_c) :- c.
test(subgoals) :- a, b, e, f.
:- end_tests(propositional).
:- begin_tests(aristotle).
test(socrates_is_mortal) :- mortal(socrates).
test(only_socrates, all(X == [socrates])) :- mortal(X).
test(unknown_is_not_provable, fail) :- mortal(zeus).
:- end_tests(aristotle).
:- begin_tests(royal_family).
test(victoria_george5, nondet) :- g(victoria,george5).
test(victoria_grandchildren, all(X == [george5])) :- g(victoria,X).
test(all_grandparents, Ps == [alexandra-george6, edward7-george6,
                              george5-elizabeth2, victoria-george5]) :-
    setof(X-Y, g(X,Y), Ps).
test(parent_is_not_grandparent, fail) :- g(victoria,edward7).
:- end_tests(royal_family).
