% Exercise 15: f(x) = 1 if x = 1, and 5 otherwise.
% The result is unified after the cut, so f(1,5) is correctly false.
f(X,R) :- X =:= 1, !, R = 1.
f(_,5).

% Exercise 16: sum of the first n integers.
% without recursion (Gauss formula)
sumN_formula(N,S) :- integer(N), N >= 0, S is N*(N+1)//2.

% with recursion
sumN(0,0).
sumN(N,S) :- integer(N), N > 0, M is N-1, sumN(M,T), S is T+N.
