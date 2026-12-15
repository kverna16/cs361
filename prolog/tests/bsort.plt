:- use_module(library(plunit)).
:- ensure_loaded('../slides/bsort').
:- begin_tests(bsort).
test(slide_example, all(S == [[1,2,3,5]])) :- bsort([5,2,3,1],S).
test(empty, all(S == [[]])) :- bsort([],S).
test(single, all(S == [[7]])) :- bsort([7],S).
test(duplicates_kept, all(S == [[1,1,2,3,3]])) :- bsort([3,1,3,2,1],S).
test(reverse_sorted, S == L) :- numlist(1,60,L), reverse(L,R), bsort(R,S).
test(random_against_msort, forall(between(1,500,_))) :-
    random_between(0,25,N), length(L,N), maplist(random_between(-30,30),L),
    findall(S, bsort(L,S), [S1]), msort(L,E), S1 == E.
test(wrong_answer_rejected, fail) :- bsort([2,1],[2,1]).
:- end_tests(bsort).
