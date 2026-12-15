# CS 361: SML and Prolog

Kailyn Verna · Computer Science, Pace University · Fall 2026

This repository holds my CS 361 homework: the SML and Prolog code from the course slides,
my solutions to the exercises, and automated tests for both.

## Layout

| Path | Contents |
|---|---|
| [`sml/slides.sml`](sml/slides.sml) | SML code from the slides |
| [`sml/exercises.sml`](sml/exercises.sml) | SML exercises: types, `isEmpty`, `fib`, adding 5 to a list |
| [`sml/tests.sml`](sml/tests.sml) | SML tests |
| [`prolog/slides/`](prolog/slides/) | Prolog programs from the Predicate Logic and Prolog slides |
| [`prolog/exercises/`](prolog/exercises/) | Family relations, functions, sums, math, lists |
| [`prolog/tests/`](prolog/tests/) | Prolog tests (PL-Unit) |
| [`docs/answers.md`](docs/answers.md) | Written exercise answers |
| [`results/`](results/) | Saved output of a test run |

## Running it

Requires [SML/NJ](https://www.smlnj.org/) and [SWI-Prolog](https://www.swi-prolog.org/).
On Ubuntu: `sudo apt-get install smlnj swi-prolog-nox`.

```bash
./run_tests.sh        # everything; exits non-zero on any failure
```

To try a program by hand, from the repository root:

```bash
sml sml/slides.sml
swipl prolog/slides/talkswith.pl     # then: talkswith(Who, allen).
```

## How the code is tested

- **Expected values:** every slide example and exercise is checked against a known answer.
- **Edge cases:** empty lists, zero, negative input, duplicates.
- **Negative cases:** queries that should fail, and finite queries are checked for extra answers.
- **Comparison tests:** list predicates and sorting are compared with built-ins on hundreds of
  random inputs; the two versions of `sumN`, `fib` and `add5` are compared with each other.
- **Trace:** [`results/trace_factorial.txt`](results/trace_factorial.txt) reproduces the tracing slide.
- **Continuous integration:** GitHub Actions runs `run_tests.sh` on every push (see the Actions tab).

Saved run: **39 SML checks** and **3,127 Prolog test cases** passed, 0 failed
(SML/NJ 110.79, SWI-Prolog 9.0.4). Most Prolog cases come from tests repeated over many inputs.

## What testing turned up in the slide code

| Slide code | What happens | What I did |
|---|---|---|
| `fact(13)` (SML) | Raises `Overflow` where `int` is 31-bit | Kept `fact`, handled the exception, added an `IntInf` version |
| `length` using `L = []` (SML) | Works only on equality types; compiler warns `polyEqual` | Kept as written; `isEmpty` uses pattern matching |
| `append` / `append1` (Prolog) | Names do not match, so `append1` always fails | Fixed in `lists.pl`; original kept in `append_as_printed.pl` |
| `f(X,5) :-.` (cut slide) | Syntax error | Written as the fact `f(_,5).` |
| Cut version of `f` "is the same as" the `X>0` version | It also gives `f(-3,5)` and accepts `f(0,5)` | Both behaviours are tested; exercise 15 unifies after the cut |
| Resolution example resolvent | Prints `bob` where `jim` follows from the premises | Noted in `resolution.pl` |

## Assumptions

- The family facts record no gender, so exercises 13 and 14 treat every child as male.
- The three given `father` facts contain no cousins or grandsons, so the tests add a temporary
  grandfather to exercise those predicates.
- "Degrees to Fahrenheit" means degrees Celsius to Fahrenheit.
