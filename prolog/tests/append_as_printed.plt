:- use_module(library(plunit)).
:- ensure_loaded('../slides/append_as_printed').
:- begin_tests(append_as_printed).
test(base_case_works, L == [x]) :- append([],[x],L).
test(typo_makes_append1_fail, fail) :- append1([english,russian],[spanish],_).
:- end_tests(append_as_printed).
