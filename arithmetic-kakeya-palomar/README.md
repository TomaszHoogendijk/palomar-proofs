# Arithmetic Kakeya: the exponent 1.6722837

There is a fixed finite set $R$ of rational slopes, none equal to $-1$, such that for every finite set $E$ of pairs of real numbers

```math
\boxed{\lvert\lbrace x-y:(x,y)\in E\rbrace\rvert\le\max_{r\in R}\,\lvert\lbrace x+ry:(x,y)\in E\rbrace\rvert^{1.6722837}}.
```

The left side counts the differences of the pairs, and each set on the right is the shadow of $E$ seen along one slope. The same holds for finite sets of integer pairs with the integer directions $(q,a)$ of the slopes $a/q$, none of them parallel to $(1,-1)$. This is the arithmetic Kakeya inequality of Katz and Tao with exponent $9001305207589498057524462501128/5382642501344198509511937369747\approx1.67228368$. The slopes are $1/(M+1+t)-1$ for all rationals $t$ whose numerator and denominator are at most a fixed, very large integer $M$.

Katz and Tao conjectured that every exponent above $1$ works with suitably many slopes. Their own exponent, from 2002, is $1.6751308\ldots$, the largest root of $x^3-4x+2$. [Epoch AI](https://epoch.ai/frontiermath/open-problems/arithmetic-kakeya) lists the question as a FrontierMath open problem and asks for a certificate in its own finite format with exponent at most $1.675$. The proof here is an entropy proof and is not in that format.

**Prior work.** The arithmetic Kakeya conjecture and the exponent $1.67513$ are from N. H. Katz and T. Tao, [New bounds for Kakeya problems](https://arxiv.org/abs/math/0102135) (2002), Theorem 4.1. [Green and Ruzsa (2017)](https://arxiv.org/abs/1712.02108) discuss the conjecture and its variants, and [Tao (2025)](https://arxiv.org/abs/2511.15135) defines the sum-difference exponent used here. [Cinna Davis and collaborators](https://github.com/1337isnot1337/solved-conjectures/tree/77db719ac21bf1eb4dfcf9634c3c79864dc99934/results/arithmetic-kakeya) were the first to claim an exponent below the Katz–Tao root, by about $10^{-24000}$, with a written proof and no explicit set of slopes (11 December 2026). [Yu Masumoto](https://github.com/masmt555/arithmetic-kakeya-bound/blob/932795211dbb03efa0db9c02c7b8d4563406daaf/MANUSCRIPT.md) gave the exponent $1.67244213751$ with an explicit set of slopes on 16 December 2026, and $1.672442092$ in a [follow-up](https://github.com/masmt555/arithmetic-kakeya-bound/blob/932795211dbb03efa0db9c02c7b8d4563406daaf/finite-directions-167244209/PAPER.md). This proof starts from Masumoto's induction and uses his sample method, his fourth line and his redraw through a single value. Part VII uses the seven-pair coupling of [Rahim Iqbal](https://github.com/abdulrahimiqbal/verified-world-records/blob/00d4e4acac99c86358b61959a5b7b0019b10a453/examples/c3b_katz_tao/PROOF.md), and Part I, §4 a hashing argument that Masumoto credits to [Pohoata and Zakharov](https://arxiv.org/abs/2411.13395). The corner is that of Katz and Tao, and the use of conditional laws follows Davis and collaborators. On 24 December 2026 [Mark Watson](https://github.com/mkwatson/arithmetic-kakeya/blob/24804e94b0226b6e6687a8cd78efc029fe5aa821/README.md) published a Lean proof of the weaker exponent $4772/2849\approx1.674974$. As far as I know, this result is new. A search on 25 December 2026 of arXiv, Zenodo, Palomar, Tao's list of optimization constants, Epoch AI's page and GitHub found no exponent below Masumoto's for this question.

**Status.** Lean checks every step of the proof. Apart from Lean, the proof has been read only by AI. No human mathematician has checked it yet.

## How the proof works

The proof works with random variables instead of sets. For a random pair $(X,Y)$ with finitely many values it shows
```math
H(X-Y)\le1.6722837\,\max_{r\in R}H(X+rY),
```
where $H$ is Shannon entropy. Taking $(X,Y)$ uniform on one pair for each difference gives the bound for sets.

Katz and Tao's argument draws three random lines that meet in pairs, a corner, and compares the entropies of the points where they meet. Masumoto turned this into a finite induction in which each round improves a few linear inequalities between entropies. Part I adds a new step that reuses one cheap point of a line in the next corner, and runs twelve rounds of it. Parts II to VI add five more inequalities of this kind, each with its own coefficients. Part VII proves a weighted inequality, $12H(a,b)\le9H(a)+9H(b)+4H(a+b)$ when the difference $a-b$ determines the pair, and lists 568 steps, each of which derives new coefficients from earlier ones. The last two steps give the fraction above. The written proof is in [PROOF.md](PROOF.md), an overview with links to its seven parts.

## The Lean package

[Challenge.lean](Challenge.lean) states the two theorems with deliberate `sorry` placeholders. It imports only Mathlib and has no definitions of its own.

| Theorem | Statement |
|---|---|
| `AK.real_theorem` | Some finite set of rational slopes, not containing $-1$, gives the bound above for every finite set of pairs of reals |
| `AK.integer_theorem` | The same for finite sets of integer pairs and a finite set of integer directions $v$ with $v_1+v_2\ne0$, so none of them parallel to $(1,-1)$ |

`1.6722837` is the real number $16722837/10^7$. [Solution.lean](Solution.lean) proves both from `real_bound` and `integer_bound` in [Main.lean](ArithmeticKakeya/Main.lean), which name the slopes and the directions. [comparator.json](comparator.json) names the two theorems and allows only the axioms `propext`, `Quot.sound` and `Classical.choice`. There is no `sorry` outside Challenge.lean and no `native_decide`. The development also proves the entropy form, `AK.entropy_bound`, the exact fraction, `AK.kakeya_cert_exact` in [CertFinal.lean](ArithmeticKakeya/CertFinal.lean), and the weaker bounds of Parts I and II.

In Lean the bound $M$ on the numerators and denominators of the times $t$ is $Q_{28214}(0)$, where $Q$ is the recursion of Part I, §3. This is below $2^{2^{80000}}$. The written proof states the theorem with its own bound $P_{\ast}=2^{2^{131328}}$ and counts heights in its own way. Both theorems only claim that some finite set of slopes or directions works, so this does not change what is proved.

The same proof, without Lean's module system, is in the folder [arithmetic-kakeya](https://github.com/TomaszHoogendijk/lean-proofs/tree/main/arithmetic-kakeya) of lean-proofs, with a table of its files. This package adds the module headers, states the two theorems of its Statement.lean directly in Challenge.lean and moves their proofs from Main.lean to Solution.lean. Two casts in [CertRules.lean](ArithmeticKakeya/CertRules.lean) get an extra `push_cast`, because the module system does not unfold them. The proofs are otherwise unchanged. [FinDist.lean](ArithmeticKakeya/FinDist.lean), the finite laws and entropy, is the same file as in the registered [four-slope entry](../katz-tao-four-slopes-palomar/) (PALOMAR-2026-12-25-000012). The 568 steps of Part VII are in [scripts/certificate-568.json](scripts/certificate-568.json), and `python3 scripts/gen_certdata.py ArithmeticKakeya/CertData.lean` writes them into Lean byte for byte. The script needs only Python 3 and need not be trusted, because Lean checks every step.

## Checking the proof

The package pins Lean and Mathlib 4.37.1. In this folder, run

```sh
lake exe cache get
lake build
lake comparator
```

`lake build` checks the proof. It takes about seven minutes on four cores after the Mathlib cache is downloaded, and needs up to 9 GB of memory. `lake comparator`, which needs Linux with bubblewrap, checks that Solution.lean proves exactly the statements of Challenge.lean, with no other axioms. A local run on 25 December 2026, in the sandbox and also with the two outside kernels con-ron and NanoDa that Palomar uses, accepted both theorems. That run is not Palomar's own verification. The [licence](LICENSE) is Apache-2.0.

## Who did what

Tomasz Hoogendijk chose this problem from an AI-generated shortlist, directed the project, asked the run to go on after it had stopped short of Masumoto's bound, and decided to publish the result. Claude (Anthropic) proposed the problem while scouting and wrote the prompt. ChatGPT (OpenAI) found the proof and wrote the list of 568 steps. Separate Claude readings found no gap and replayed the list, and Claude wrote the Lean proof, the script, this package and this page.
