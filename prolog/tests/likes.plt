:- use_module(library(plunit)).
:- ensure_loaded('../slides/likes').
:- begin_tests(likes).
test(mary_likes, all(X == [sue,tom])) :- likes(mary,X).
test(who_likes_mary, all(X == [john])) :- likes(X,mary).
test(all_pairs, all(X-Y == [john-mary, mary-sue, mary-tom])) :- likes(X,Y).
test(not_symmetric, fail) :- likes(mary,john).
test(closed_world, fail) :- likes(tom,_).
:- end_tests(likes).
