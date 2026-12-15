:- use_module(library(plunit)).
:- ensure_loaded('../slides/recursion').
ref_fib(N,F) :- ref_fib(N,1,1,F).
ref_fib(0,A,_,A) :- !.
ref_fib(N,A,B,F) :- M is N-1, C is A+B, ref_fib(M,B,C,F).
:- begin_tests(recursion).
test(factorial_base, all(F == [1])) :- factorial(0,F).
test(factorial_4, all(F == [24])) :- factorial(4,F).
test(factorial_bignum, F == 2432902008176640000) :- factorial(20,F), !.
test(factorial_recurrence, forall(between(1,100,N))) :-
    once(factorial(N,F)), M is N-1, once(factorial(M,G)), F =:= N*G.
test(factorial_negative, fail) :- factorial(-3,_).
test(factorial_check_wrong, fail) :- factorial(5,100).
test(fib_first_ten, Fs == [1,1,2,3,5,8,13,21,34,55]) :-
    findall(F, (between(0,9,N), fib(N,F)), Fs).
test(fib_matches_reference, forall(between(0,20,N))) :-
    findall(F, fib(N,F), [F1]), ref_fib(N,F1).
test(fib_negative, fail) :- fib(-1,_).
:- end_tests(recursion).
