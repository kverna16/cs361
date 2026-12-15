% Tracing slide: print the Call/Exit ports of factorial(4,X).
:- use_module(library(prolog_trace)).
:- consult(slides/recursion).
:- leash(-all), trace(factorial/2).
:- factorial(4,X), !, format("Result: X = ~w~n", [X]).
