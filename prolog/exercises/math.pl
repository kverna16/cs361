% Exercises 11 and 12.
perimeterrectangle(L,W,P) :- L >= 0, W >= 0, P is 2*(L+W).
arearectangle(L,W,A)      :- L >= 0, W >= 0, A is L*W.

perimetercircle(R,P) :- R >= 0, P is 2*pi*R.
areadisk(R,A)        :- R >= 0, A is pi*R*R.

% sqrt, sin, cos, tan (radians), natural log (ln) and exp are evaluated by is/2.
math_demo(X, Sqrt, Sin, Cos, Tan, Ln, Exp) :-
    Sqrt is sqrt(X), Sin is sin(X), Cos is cos(X), Tan is tan(X),
    Ln is log(X), Exp is exp(X).

% radians to degrees
degrees(Radians,Degrees) :- Degrees is Radians*180/pi.

% degrees Celsius to degrees Fahrenheit
degreesToFahrenheit(C,F) :- F is C*9/5+32.
