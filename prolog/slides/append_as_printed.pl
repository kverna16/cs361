% Slide: the two append clauses exactly as printed, kept to show the typo.
% The base case is for append/3, the recursive case is for append1/3,
% so append1 can never succeed.
append([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
