% Slide: cut, example 1.
% The slide writes the second clause as "f(X,5) :-." which is a syntax error;
% a clause with an empty body is written as a fact.
f(0,1) :- !.
f(_,5).
