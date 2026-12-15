:- use_module(library(plunit)).
% Unification slides, the "Prolog language" slide and exercise 10.
:- begin_tests(unification).
test(brotherof, [X,Y] == [bill,john]) :- brotherof(john,X) = brotherof(Y,bill).
test(identity) :- b = b.
test(sigma, mortal(X) == mortal(socrates)) :- man(X) = man(socrates).
test(conflict, fail) :- f(a) = g(a).
test(decompose, [X,Y] == [1,2]) :- f(X,2) = f(1,Y).
test(occurs_check, fail) :- unify_with_occurs_check(X, f(X)).
:- end_tests(unification).
:- begin_tests(exercise10_operators).
test(is_true)                 :- 12 is 2*6.
test(unify_expr, fail)        :- 14 = 2*7.
test(identical_expr, fail)    :- 14 == 2*7.
test(arith_equal)             :- 14 =:= 2*7.
test(arith_equal_commuted)    :- 2+3 =:= 3+2.
test(not_identical, fail)     :- 2+3 == 3+2.
test(not_unifiable, fail)     :- 12 \= 12.
test(arith_unequal)           :- 14 =\= 2*6.
test(arith_unequal_sides)     :- 7-2 =\= 9-2.
test(not_identical_term)      :- 14 \== 2*7.
:- end_tests(exercise10_operators).
:- begin_tests(language_slide).
test(assignment, X =:= 9) :- X is 4+5.
test(sin, X =:= 1.0) :- X is sin(pi/2).
test(functions) :-
    7 mod 3 =:= 1, abs(-4) =:= 4, min(2,9) =:= 2, max(2,9) =:= 9,
    sign(-8) =:= -1, 2^10 =:= 1024, sqrt(16) =:= 4.0.
test(random_in_range, forall(between(1,100,_))) :- X is random(10), X >= 0, X < 10.
test(comparisons) :- 3 > 2, 2 < 3, 3 >= 3, 3 =< 3, a \== b.
test(types) :-
    var(_), nonvar(a), integer(3), float(2.5), number(5), atom(john), string("Hello").
:- end_tests(language_slide).
