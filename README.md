# palomar-proofs

Five results, two about games and three about sums and differences, proved in Lean 4
and registered in the [Palomar registry](https://palomar-registry.org). They come from an AI research
process that I, Tomasz Hoogendijk, designed and run.

| Result | In one sentence | Registry entry |
| --- | --- | --- |
| [The fashion game](fashion-game-palomar/) | The exact best guaranteed score when everyone wants to differ from their neighbours, with three choices and equal groups | [PALOMAR-2026-12-21-000077](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-21-000077) |
| [Litt's game](litt-game-palomar/) | The favourite can switch as many times as you like, even with one fixed set of letter probabilities | [PALOMAR-2026-12-21-000133](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-21-000133) |
| [Sums and differences of one set](freiman-pigarev-palomar/) | A set with few sums has fewer differences than the limit from 1973 allowed | [PALOMAR-2026-12-24-000129](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-24-000129) |
| [The reverse direction](freiman-pigarev-reverse-palomar/) | A set with few differences has fewer sums than the limit from 1973 allowed | [PALOMAR-2026-12-25-000186](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-25-000186) |
| [The four-slope constant](katz-tao-four-slopes-palomar/) | A limit from 1999 on the differences of chosen pairs, 7/4, can be lowered to 391/224 | [PALOMAR-2026-12-25-000012](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-25-000012) |

Each folder explains the statement, the main idea and the earlier work I found.
As far as I know, all five results are new. In Litt's game, a single probability
distribution on three letters allows any number of strict lead reversals as the
words vary. In the fashion game, the formula gives the exact optimum for three
actions and any number of equal-sized groups. A search of arXiv, Palomar and
GitHub on 22 December 2026 found no earlier proof of either result in this
generality. The other three lower the best known exponents in questions on
[Tao's list of optimization constants](https://teorth.github.io/optimizationproblems/).
The searches for those, on 23 December 2026, are described in their folders.

## The fashion game

People are split into equal groups, and everyone is a neighbour of everyone
outside their own group. Each person picks one of three options and wants as few
neighbours as possible to pick the same one. The proof gives the smallest
possible worst case for every number of groups and every group size.

The game on these graphs comes from
[Yuki Goto and Yoshio Sano](https://arxiv.org/abs/2612.25267), who settled
earlier cases. The four-group case was
[already proved by ElonSG](https://github.com/the-omega-institute/trureturing/pull/45134),
and this proof builds on that work. A key bound is due to
[Jun Lan and Wensong Lin](https://arxiv.org/abs/2106.07398).

## Litt's game

Two words of the same length and probability compete in one random text, and the
word that appears more often wins. Which word is the favourite can depend on the
length of the text. The proof shows that one fixed set of probabilities on three
letters allows any number of switches, if you may choose the two words. It shows
that such probabilities exist, but does not give their values.

The question was motivated by
[Vaios Laschos's paper](https://arxiv.org/abs/2612.29309), and the Lean
definitions of the game come from
[his repository](https://github.com/artnoage/litts-game-lean). Examples with
several switches were already known. A
[note by Andrew Caleshu](https://github.com/Caleshu/math-conjectures/blob/b103f58da59de4d7b1bf24ad7ff33af1843b0851/ResearchNotes/LittGameReversals/full-paper.tex)
reports a finite limit for each fixed word length. That fits with this result,
where the words may get longer.

## Sums and differences of one set

Take a finite set $A$ of numbers. $A+A$ is the set of all sums of two of them, and
$A-A$ the set of all differences. If there are few sums, how many differences can
there be? G. A. Freiman and V. P. Pigarev proved in 1973 that
$\lvert A-A\rvert\le\lvert A+A\rvert^{4/3}$. This proof lowers the exponent to
$4/3-1/912$ for every set with at least two elements, in any abelian group.

This is constant [3e](https://teorth.github.io/optimizationproblems/constants/3e.html)
in Tao's list.

The [reverse direction](freiman-pigarev-reverse-palomar/) asks how many sums there can
be if there are few differences. Freiman and Pigarev's exponent was $4/3$ there too.
This proof lowers it to $4/3-106/66495$, again for every set with at least two
elements in any abelian group. The page of constant 3e mentions this direction.

## The four-slope constant

Take two finite sets $A$ and $B$, and choose some of the pairs $(a,b)$. If the sets
$A$ and $B$, the sums $a+b$ and the values $a+2b$ each have at most $N$ elements, how
many differences $a-b$ can there be?
[Nets Katz and Terence Tao](https://arxiv.org/abs/math/9906097) proved in 1999 that
there are at most $N^{7/4}$. This proof lowers the exponent to $391/224=7/4-1/224$, in
any abelian group. It starts from their four pairs and uses an idea from
[Justin Bronder](https://github.com/Aargau/katz-tao-four-slope).

This is constant [3c](https://teorth.github.io/optimizationproblems/constants/3c.html)
in Tao's list. The question comes from the arithmetic approach to the Kakeya problem.
A few hours after this proof was first published,
[Mark Watson](https://github.com/mkwatson/four-slope-below-7-4) began to publish weaker
exponents below $7/4$ for real numbers, with separate Lean proofs.

## Who did what

I designed the process, chose the problems, decided when to redirect or stop a run
and chose what to publish. For the two games, OpenAI Codex developed the mathematics
and wrote the Lean proofs, and Claude reviewed them. For the other three, Claude proposed
the problems, ChatGPT found the proofs, and Claude checked them and wrote the Lean
proofs. Lean checks every step of the proofs. No human expert
has reviewed them.

## Checking the proofs

All five folders use Lean and Mathlib 4.37.1. Inside any folder, run `lake build`
to check the proofs and `lake comparator` to compare them with the registered
statements. The unproved statements in each `Challenge.lean` are intentional:
that file only states what is to be proved.

My other Lean proofs are in
[lean-proofs](https://github.com/TomaszHoogendijk/lean-proofs).
Licence: [Apache-2.0](LICENSE).
