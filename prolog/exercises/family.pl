% Exercises 13 and 14. father(F, C): F is the father of C.
% Assumption: the database records no gender, so every child is treated as male.
:- dynamic father/2.
father(john,paul).
father(jim,andrew).
father(john,bill).

% brother(X,Y): different people with the same father.
brother(X,Y) :- father(F,X), father(F,Y), X \== Y.

% cousin(X,Y): their fathers are brothers.
cousin(X,Y) :- father(FX,X), father(FY,Y), brother(FX,FY).

% grandson(X,Y): X is a grandson of Y.
grandson(X,Y) :- father(Y,P), father(P,X).

% descendent(X,Y): X is a descendent of Y.
descendent(X,Y) :- father(Y,X).
descendent(X,Y) :- father(Y,Z), descendent(X,Z).
