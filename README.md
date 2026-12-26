# Lower bounds for time-dependent layout measurements

Chris Blaschke (Ax0s) · Preprint, not peer reviewed · [Paper (PDF)](paper/layout-barrier.pdf) · [All versions on Zenodo](https://doi.org/10.5281/zenodo.23845341) · [All our research](https://github.com/chrisblaschke/research)

A counting algorithm can split its variables into groups and pass short summaries between them. If the groups and summaries can change at every step, how much can that reduce the cost?

When each variable occurs in a bounded number of constraints and many constraints cross every balanced cut, this paper puts a lower bound on the cost charged by [OpenAI’s layout analysis](https://github.com/openai/math/tree/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026). One determinant tracks all the steps, even when they use different measurements. The bound limits that way of estimating cost, not the running time of every counting algorithm.

## Results

In a layout (§2), $n$ variables are partitioned into $r$ groups at each of $Q$ evaluation points. Each factor has a scope (the variables it uses) and an assigned group at each point. Replacement polynomials have degree at most $R$, where $1\le R<Q$. At each point the groups use at most $2\tau n$ integer measurement rows in total, each of $\ell_1$ norm at most $D$. For total product degree $O(n)$, the normalized exponent in the upper-bound analysis is

$$
F=\frac{R}{Q}\log_2\frac{2Q}{R}+\tau\log_2(2D+1)+\frac1r.
$$

**Expanding scopes (Theorem 3).** Suppose each variable occurs in at most $b$ scopes and every set $W$ of $n/4$ to $n/2$ variables has at least $h\lvert W\rvert$ factors meeting both sides of the cut. For fixed $b,h>0$, every such layout satisfies

$$
F\ge c_{b,h}\frac{\log_2(2Q)}{\sqrt Q}.
$$

With the additional capacity condition $Q\log_2 r\le K\log_2 n$ for fixed $K$, for sufficiently large $n$,

$$
F\ge c_{b,h,K}\frac{(\log_2\log_2 n)^{3/2}}{\sqrt{\log_2 n}}.
$$

The constants are positive. Bounded incidence, expansion and capacity are not part of the layout definition.

- **Determinant (Theorem 1).** Give each group at each point a sign. Score a schedule by summing its group's signs over time. If $m$ distinct variables score at most $-L$ and each has an incident factor scoring at least $L$, then $m(L-R)\le\sum_t c_t$, where $c_t$ counts measurement rows at point $t$. No expansion or integrality is needed.
- **Auxiliary coordinates (Theorem 4).** On the full label space $B=([r]\times[r])^Q$, allow a different correction space of dimension at most $\varepsilon\lvert B\rvert$ at each point. For $r\ge2$, fixed $K>0$, $0<\varepsilon\le K/Q$ and sufficiently large $Q$, the degree satisfies $R\ge c_K\min\{Q,\sqrt{Q\ln(1/\varepsilon)}\}$.
- **Partner times (Proposition 5, Corollary 6).** Take an $m\times m$ polynomial matrix $A$ of degree at most $R$ with $A(0)=I$. At each point, sum the ranks of the blocks in each column group whose rows are assigned to other groups. Interpolation uses other evaluation points that measure entries missed at a given point. For the binary coset family with $m$ rows, $\Delta$ directions and $R$ symmetric partners per direction, the minimum total measured-block rank is exactly $m(\Delta-R)$ when $R\le\Delta$.
- **One partner per direction (Theorem 7, Proposition 10).** On a paired $j$-cube, every row schedule differs from every column schedule in $\Delta=j$ positions. For integers $q\ge3$, $s\ge1$, $j=s(2q^2+2q+2)$ and $R=2sq(q+1)$, the construction achieves total measured-block rank $(q+1)4^{-q}m(\Delta-R)$, even over the rationals after repeating schedules. In contrast, if off-diagonal entries have degree at most $d\ge1$, the rank sum is at least $m(j-R)/(d\,2^{d-1})$. For $\Delta\ge2R$, this gives $m\Delta/8$ for quadratic and $m\Delta/24$ for cubic off-diagonal entries.

## What this paper does not claim

- [Tulsyan (§§2–3, 7)](https://github.com/xennygrimmato/math/blob/a4f924c1419cbc43564c3792925d8bb182ca932c/research/permanent/parity-barrier.md) and [Olivier](https://gist.github.com/antoine-olivier/d269b3b449d3a2cdb021dc0ee5d0fc82) studied a fixed matrix. Theorem 4 allows time-dependent corrections but requires small measurement spaces. Balanced schedules alone need not force large degree (§5).
- Theorem 7 refutes a matrix conjecture, not a layout lower bound. Its saving requires $\Delta/R\to1$. Section 8 explains how a rank bound of order $m\Delta$ for all cross-pairs at distance at least $\Delta\ge CR$, for some fixed $C>1$, would imply $F=\Omega(1/\sqrt{\log n})$ on linked bounded-incidence scopes without the capacity assumption. Proposition 10 does not supply this general bound.

## Verify

From the repository root with Bash and [uv](https://docs.astral.sh/uv/) installed:

```sh
bash verify/run_all.sh
```

Allow a few seconds to a minute. The runner uses uv to supply SymPy and stops on the first failure. It regenerates [certificates.json](verify/certificates.json) for small layouts, determinants and sign probabilities, then checks projection and rank identities, the counterexample’s Clifford matrices and the interpolation in Proposition 10. These exact finite checks do not prove the general theorems.

## Build the paper

With [Tectonic](https://tectonic-typesetting.github.io/) installed, from the repository root:

```sh
cd paper
tectonic layout-barrier.tex
```

## Known corrections

**Version 1.3, Theorem 1 (credit).** We missed an independent observation by [Dias and Lima, §9](https://arxiv.org/abs/2611.00517v1), submitted to arXiv earlier on the day we released version 1.0. For two occurrences and one measurement row, their $2\times2$ minor equals 1 at $T=0$, so it has at most $2R$ roots. They left the case of several rows open. Theorem 1 uses a determinant of arbitrary size and counts rank loss with multiplicity for any number of rows. Its bound is unchanged and uses the cost model of §2, not theirs. It does not settle their question.

## Versions

- v1.3 · 2026-11-03 · [10.5281/zenodo.23923523](https://doi.org/10.5281/zenodo.23923523) · Added Proposition 10 for bounded off-diagonal degree and its interpolation check.
- v1.2 · 2026-11-02 · [10.5281/zenodo.23900309](https://doi.org/10.5281/zenodo.23900309) · Explained why the counterexample needs degree close to separation and stated the slack question.
- v1.1 · 2026-11-02 · [10.5281/zenodo.23899567](https://doi.org/10.5281/zenodo.23899567) · Refuted the far-pair conjecture from v1.0 (Theorem 7).
- v1.0 · 2026-10-31 · [10.5281/zenodo.23845342](https://doi.org/10.5281/zenodo.23845342) · Determinant, expansion, auxiliary-coordinate and partner-time bounds.

## Cite

Use [CITATION.cff](CITATION.cff) for the latest release or the DOI above for the version you used.

## License and AI disclosure

Paper: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Code: [MIT](LICENSE).

AI systems contributed to the research, developed proofs, wrote code and drafted the manuscript. No human expert has reviewed the paper. Chris Blaschke takes full responsibility.
