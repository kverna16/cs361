% Slide: explicit definitions.
% f(x) = if x=0 then 1 else 5   (the slide's version only covers x >= 0)
f(0,1).
f(X,5) :- X>0.

% g(x) = 2*x
g(X,Y) :- Y is 2*X.
