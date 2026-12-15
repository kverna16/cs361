(* CS 361 - SML code from the slides.
   Definitions the slides showed inside comments are uncommented so they run. *)

(* max of 2 numbers *)
fun max(x,y) = if (x>y) then x else y;
max(5,8);

fun fact(n) = if n = 0 then 1 else n*fact(n-1);
(* The slide calls fact(13). 13! = 6227020800 does not fit in the 31-bit int of
   older SML/NJ releases (it raises Overflow), so the exception is handled here. *)
fact(13) handle Overflow => (print "fact(13): Overflow with this int size\n"; ~1);

(* The same function with arbitrary-precision integers works on every release *)
fun factBig (n : IntInf.int) : IntInf.int = if n = 0 then 1 else n * factBig(n-1);
factBig 13;

fun fib(n) = if n = 0 orelse n = 1 then 1 else fib(n-1) + fib(n-2);
fib(27);

val t = (1, true, (1,2));
(* #5(t); *)   (* stays commented out: t has only 3 components, so this is a type error *)
[];

(* "L = []" requires an equality type, so SML/NJ warns "calling polyEqual" *)
fun length(L) = if L = [] then 0 else 1 + length(tl(L));
length([1,7,5]);
