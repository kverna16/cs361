(* Test suite for the SML code. Run from the repo root:  sml sml/tests.sml *)
use "sml/slides.sml";
use "sml/exercises.sml";

val passed = ref 0;
val failed = ref 0;

fun check (name : string) (ok : bool) =
  if ok then (passed := !passed + 1; print ("PASS  " ^ name ^ "\n"))
  else (failed := !failed + 1; print ("FAIL  " ^ name ^ "\n"));

(* helpers for property tests *)
fun range (a, b) = if a > b then [] else a :: range (a + 1, b);
fun forAll xs p = List.all p xs;

(* small deterministic pseudo-random lists, so every run tests the same inputs *)
fun next s = (s * 1103 + 12345) mod 100003;
fun randList (_, 0) = []
  | randList (s, n) = (next s mod 201 - 100) :: randList (next s, n - 1);
val randomLists = map (fn i => randList (i * 37 + 1, i mod 25)) (range (0, 499));

(* max *)
check "max(5,8) = 8" (max(5,8) = 8);
check "max(8,5) = 8" (max(8,5) = 8);
check "max of equal values" (max(4,4) = 4);
check "max of negatives" (max(~3,~9) = ~3);
check "max is symmetric and >= both inputs (2601 pairs)"
  (forAll (range (~25, 25)) (fn a => forAll (range (~25, 25)) (fn b =>
     max(a,b) = max(b,a) andalso max(a,b) >= a andalso max(a,b) >= b
     andalso (max(a,b) = a orelse max(a,b) = b))));

(* fact *)
check "fact(0) = 1" (fact 0 = 1);
check "fact(1) = 1" (fact 1 = 1);
check "fact(5) = 120" (fact 5 = 120);
check "fact(12) = 479001600" (fact 12 = 479001600);
check "fact n = n * fact(n-1) for n in 1..12" (forAll (range (1, 12)) (fn n => fact n = n * fact (n - 1)));
check "fact(13) is exact, or raises Overflow when int is too small"
  ((IntInf.fromInt (fact 13) = factBig 13) handle Overflow =>
     (case Int.precision of SOME bits => bits < 34 | NONE => false));
check "factBig 13 = 6227020800" (factBig 13 = valOf (IntInf.fromString "6227020800"));
check "factBig 20 = 2432902008176640000" (factBig 20 = valOf (IntInf.fromString "2432902008176640000"));

(* fib, slide version and pattern-matching version *)
check "fib first ten values" (map fib (range (0, 9)) = [1,1,2,3,5,8,13,21,34,55]);
check "fib(27) = 317811" (fib 27 = 317811);
check "fibPM agrees with fib for 0..22" (forAll (range (0, 22)) (fn n => fibPM n = fib n));

(* tuple *)
check "#1 t = 1" (#1 t = 1);
check "#2 t = true" (#2 t);
check "#3 t = (1,2)" (#3 t = (1,2));

(* length *)
check "length [] = 0" (length ([] : int list) = 0);
check "length [1,7,5] = 3" (length [1,7,5] = 3);
check "length of strings" (length ["a","b"] = 2);
check "length agrees with List.length (500 random lists)"
  (forAll randomLists (fn l => length l = List.length l));

(* isEmpty *)
check "isEmpty []" (isEmpty ([] : int list));
check "isEmpty [1] is false" (not (isEmpty [1]));
check "isEmpty works on real list" (not (isEmpty [1.5]));
check "isEmpty agrees with null (500 random lists)"
  (forAll randomLists (fn l => isEmpty l = null l));

(* types *)
check "int * real value" (#1 intTimesReal = 3 andalso Real.== (#2 intTimesReal, 4.5));
check "(int * real) -> int" (addFloor (3, 4.9) = 7);
check "addFloor with negative real" (addFloor (3, ~0.5) = 2);
check "bool list" (boolList = [true,false,true]);
check "bool list list" (List.concat boolListList = [true,false,true]);
check "f(3, 9.0) = 3.0" (Real.== (f(3, 9.0), 3.0));
check "f(4, 9.0) = 9.0" (Real.== (f(4, 9.0), 9.0));

(* add 5 *)
check "add5 []" (add5 [] = []);
check "add5 [1,2,3]" (add5 [1,2,3] = [6,7,8]);
check "add5Map [1,2,3]" (add5Map [1,2,3] = [6,7,8]);
check "add5 and add5Map agree (500 random lists)"
  (forAll randomLists (fn l => add5 l = add5Map l));
check "add5 preserves length" (forAll randomLists (fn l => length (add5 l) = length l));

print ("\nSML summary: " ^ Int.toString (!passed) ^ " passed, "
       ^ Int.toString (!failed) ^ " failed\n");
OS.Process.exit (if !failed = 0 then OS.Process.success else OS.Process.failure);
