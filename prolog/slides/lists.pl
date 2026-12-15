% Slide: definitions of functions on lists.
member(X,[X|_]).
member(X,[_|Y]) :- member(X,Y).

% Corrected: the slide names the second clause append1, which leaves the
% predicate without a base case (see append_as_printed.pl).
append([],X,X).
append([H|T],Y,[H|Z]) :- append(T,Y,Z).
