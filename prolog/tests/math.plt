:- use_module(library(plunit)).
:- ensure_loaded('../exercises/math').
near(A,B) :- abs(A-B) < 1.0e-9.
:- begin_tests(exercises11_12).
test(rectangle) :- perimeterrectangle(3,4,P), P =:= 14, arearectangle(3,4,A), A =:= 12.
test(rectangle_zero) :- arearectangle(0,9,A), A =:= 0.
test(rectangle_negative, fail) :- arearectangle(-1,2,_).
test(circle) :- perimetercircle(1,P), near(P, 2*pi), areadisk(2,A), near(A, 4*pi).
test(circle_negative, fail) :- areadisk(-1,_).
test(math_ops) :-
    math_demo(1.0,Sq,Si,Co,Ta,Ln,Ex),
    near(Sq,1), near(Ln,0), near(Ex,e), near(Ta,Si/Co), near(Si*Si+Co*Co,1).
test(degrees) :- degrees(pi,D), near(D,180), degrees(pi/2,H), near(H,90).
test(fahrenheit, forall(member(C-F, [0-32, 100-212, -40 - -40, 37-98.6]))) :-
    degreesToFahrenheit(C,X), near(X,F).
:- end_tests(exercises11_12).
