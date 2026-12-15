(* CS 361 - SML exercises *)

(* A function that tests whether a list is empty: true if empty, false otherwise.
   Pattern matching works on any list, including real list. *)
fun isEmpty [] = true
  | isEmpty _  = false;

(* "What are the types in SML?" - one value of each basic and compound type *)
val anInt      : int    = 42;
val aReal      : real   = 3.14;
val aBool      : bool   = true;
val aString    : string = "cs361";
val aChar      : char   = #"a";
val aUnit      : unit   = ();
val aRecord    : {name : string, year : int} = {name = "SML", year = 1983};

(* Expressions or functions of the requested types *)
val intTimesReal : int * real = (3, 4.5);
val addFloor : (int * real) -> int = fn (n, r) => n + floor r;
val boolList : bool list = [true, false, true];
val boolListList : bool list list = [[true], [], [false, true]];

(* "What is the type of f?"  Answer: int * real -> real
   x is compared with the int 3, and both branches must be the real type of 3.0. *)
fun f(x,y) = if x = 3 then 3.0 else y;

(* fib using pattern matching *)
fun fibPM 0 = 1
  | fibPM 1 = 1
  | fibPM n = fibPM (n-1) + fibPM (n-2);

(* Add 5 to every element of a list, without map *)
fun add5 [] = []
  | add5 (x::xs) = (x + 5) :: add5 xs;

(* The same with map *)
val add5Map = map (fn x => x + 5);
