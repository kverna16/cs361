:- use_module(library(plunit)).
% The given facts contain no cousins or grandsons, so some tests add
% a temporary grandfather "george" above john and jim.
:- ensure_loaded('../exercises/family').
grow   :- assertz(father(george,john)), assertz(father(george,jim)).
shrink :- retractall(father(george,_)).
:- begin_tests(family_given_facts).
test(brothers, all(X-Y == [paul-bill, bill-paul])) :- brother(X,Y).
test(not_own_brother, fail) :- brother(paul,paul).
test(no_cousins, fail) :- cousin(_,_).
test(no_grandsons, fail) :- grandson(_,_).
test(john_descendents, all(X == [paul,bill])) :- descendent(X,john).
:- end_tests(family_given_facts).
:- begin_tests(family_three_generations, [setup(grow), cleanup(shrink)]).
test(cousins, set(X-Y == [andrew-bill, andrew-paul, bill-andrew, paul-andrew])) :- cousin(X,Y).
test(grandsons, set(X == [andrew,bill,paul])) :- grandson(X,george).
test(son_is_not_grandson, fail) :- grandson(john,george).
test(all_descendents, set(X == [andrew,bill,jim,john,paul])) :- descendent(X,george).
test(not_upwards, fail) :- descendent(george,paul).
:- end_tests(family_three_generations).
