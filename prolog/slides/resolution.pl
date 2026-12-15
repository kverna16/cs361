% Slide: resolution example with variables.
%   p(john,jim)   and   ~p(x,y) v ~p(y,z) v g(x,z)
% resolve to  ~p(jim,z) v g(john,z).  (The slide prints "bob" where jim belongs.)
:- dynamic p/2.
p(john,jim).
g(X,Z) :- p(X,Y), p(Y,Z).
