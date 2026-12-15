# Written exercise answers

## SML

**What are the types in SML?** Basic types: `int`, `real`, `bool`, `char`, `string`, `unit`.
Built from other types: tuples (`int * real`), records, lists (`bool list`), functions (`int -> int`),
and user-defined types (`datatype`).

**Expressions or functions of these types** (code in [`sml/exercises.sml`](../sml/exercises.sml))

| Type | Example |
|---|---|
| `int * real` | `(3, 4.5)` |
| `(int * real) -> int` | `fn (n, r) => n + floor r` |
| `bool list` | `[true, false, true]` |
| `bool list list` | `[[true], [], [false, true]]` |

**Type of `fun f(x,y) = if x = 3 then 3.0 else y`:** `int * real -> real`.
`x = 3` makes `x` an `int`; both branches must have the same type, so `y` is a `real` like `3.0`.

**fib with pattern matching, and adding 5 with and without `map`:** see `fibPM`, `add5` and `add5Map`.

## Logic and Prolog

**1. Decidable / undecidable.** A yes/no problem is *decidable* if some algorithm always halts with the
correct answer for every input. It is *undecidable* if no such algorithm exists.
- Sorting: yes. Strictly it computes a result rather than answering yes/no, but it is computable by
  algorithms that always halt, and "is this the sorted version of that list?" is decidable.
- Propositional logic: decidable (a truth table has finitely many rows).
- Termination of a program: undecidable (the halting problem).
- Predicate logic: undecidable. Validity is only semi-decidable: a proof search finds a proof if the
  formula is valid, but may run forever if it is not.

**2. Aristotle's syllogism** needs predicate (first-order) logic, because it quantifies over objects.
"All men are mortal. Socrates is a man. Therefore Socrates is mortal."
`∀x (man(x) → mortal(x))`, `man(socrates)`, so `mortal(socrates)`.

**3. Is `(p ∧ q ∧ r) ∨ (w ∧ v)` in CNF?** No. CNF is a conjunction of disjunctions; here conjunctions
occur inside a disjunction.

**4. Is it in DNF?** Yes. It is a disjunction of conjunctions of literals.

**5. General CNF:** `(L11 ∨ ... ∨ L1k) ∧ ... ∧ (Ln1 ∨ ... ∨ Lnm)`, where each `L` is a literal.

**6. General DNF:** `(L11 ∧ ... ∧ L1k) ∨ ... ∨ (Ln1 ∧ ... ∧ Lnm)`.

**7. Horn clause:** a clause (disjunction of literals) with at most one positive literal. Examples:
- `mortal(X) :- man(X).` which is `¬man(X) ∨ mortal(X)`
- `grandparent(X,Y) :- parent(X,Z), parent(Z,Y).`
- `brother(X,Y) :- father(F,X), father(F,Y), X \== Y.`
  (the `\==` test is a built-in check added to the clause)

**8. `(p ∧ q) → r` in Prolog:** `r :- p, q.`

**9. How is Prolog different?** Prolog is declarative: you state facts and rules about *what* is true,
and the system searches for an answer using unification, resolution and backtracking. In most other
languages you write the steps that compute the result. To write and run a program:
write facts and rules in a `.pl` file, start `swipl`, load it with `[file].`, then type queries
ending in a period (`;` asks for the next solution).

**10. The operators** (each line is checked in `prolog/tests/unification_and_builtins.plt`)

| Query | Result | Why |
|---|---|---|
| `12 is 2*6.` | true | `is` evaluates the right side |
| `14 = 2*7.` | false | `=` unifies terms, no arithmetic |
| `14 == 2*7.` | false | `==` tests identical terms |
| `14 =:= 2*7.` | true | `=:=` compares values |
| `2+3 =:= 3+2.` | true | both are 5 |
| `2+3 == 3+2.` | false | different terms |
| `12 \= 12.` | false | `\=` means "does not unify" |
| `14 =\= 2*6.` | true | `=\=` means values differ |
| `7-2 =\= 9-2.` | true | 5 differs from 7 |
| `14 \== 2*7.` | true | `\==` means terms are not identical |

**11. Math operations** are used on the right of `is`: `X is sqrt(2)`, `sin(X)`, `cos(X)`, `tan(X)`
(radians), `log(X)` for ln, and `exp(X)`. Code: [`prolog/exercises/math.pl`](../prolog/exercises/math.pl).

**12-19.** Code in [`prolog/exercises/`](../prolog/exercises/).

## Exercise on the Normal Forms slide

Transform `¬((p ∨ q) ⇔ (p → (q ∧ True)))` into CNF.
1. `q ∧ True ≡ q`, and `p → q ≡ ¬p ∨ q`.
2. `(p ∨ q) ⇔ (¬p ∨ q)` is true exactly when `q` is true (checked on all four rows), so it equals `q`.
3. The negation is **`¬q`**, which is already in CNF.
