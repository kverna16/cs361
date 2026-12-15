:- use_module(library(plunit)).
:- ensure_loaded('../slides/talkswith').
:- begin_tests(talkswith).
% the two goals traced on the slides
test(bob_allen, fail) :- talkswith(bob,allen).
test(who_allen, all(W == [mary])) :- talkswith(W,allen).
test(all_pairs, Ps == [allen-mary, bob-mary, mary-allen, mary-bob]) :-
    setof(A-B, talkswith(A,B), Ps).
test(never_self, fail) :- talkswith(X,X).
test(symmetric) :- forall(talkswith(A,B), talkswith(B,A)).
:- end_tests(talkswith).
