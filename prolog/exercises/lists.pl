% Exercises 17, 18 and 19.
% length/2, reverse/2 and sort/2 are built in, so the versions written here use a my_ prefix.

% 17: is X an element of the list?
member(X,[X|_]).
member(X,[_|T]) :- member(X,T).

% 18: double every element.
doubleAll([],[]).
doubleAll([H|T],[D|R]) :- D is 2*H, doubleAll(T,R).

% 19: the list predicates named on the slide.
my_append([],L,L).
my_append([H|T],L,[H|R]) :- my_append(T,L,R).

my_length([],0).
my_length([_|T],N) :- my_length(T,M), N is M+1.

my_reverse(L,R) :- reverse_acc(L,[],R).
reverse_acc([],A,A).
reverse_acc([H|T],A,R) :- reverse_acc(T,[H|A],R).

% Sorts and removes duplicates, like sort/2 (insertion sort, standard order of terms).
my_sort(L,S) :- insert_all(L,[],S).
insert_all([],S,S).
insert_all([H|T],A,S) :- insert(H,A,B), insert_all(T,B,S).
insert(X,[],[X]).
insert(X,[H|T],[X,H|T]) :- X @< H, !.
insert(X,[H|T],[H|T]) :- X == H, !.
insert(X,[H|T],[H|R]) :- insert(X,T,R).
