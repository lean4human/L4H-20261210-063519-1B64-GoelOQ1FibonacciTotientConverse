# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Goel’s conjecture on the converse to the Fibonacci totient criterion (OQ1)

## Original statement

    Prove Goel's Conjecture 4.4. For every odd prime $q$ with $S(q)\ne\varnothing$, there exists a prime $p$ such that
    $$
    p\equiv 1\pmod q
    \qquad\text{and}\qquad
    z(p)\mid\pi(q).
    $$

## Source or original work

    Aradhya Goel, Sophie Germain Primes and the Totient of Fibonacci Numbers, arXiv:2604.17847v3 (22 April 2026). §10, p. 10, OQ1, and §4, p. 6, Conjecture 4.4.

## Definitions and assumptions

    Let $(F_m)_{m\ge 0}$ be the Fibonacci sequence with $F_0=0$, $F_1=1$, and $F_{m+2}=F_{m+1}+F_m$. Write $\varphi$ for Euler's totient function on positive integers.
    
    For a positive integer $n$, the Pisano period $\pi(n)$ is the least positive integer $t$ such that $F_{m+t}\equiv F_m\pmod n$ for every integer $m\ge 0$. For a prime $p$, its rank of apparition $z(p)$ is the least positive integer $k$ such that $p\mid F_k$.
    
    For each odd prime $q$, define
    $$
    S(q)=\bigl\{\,r\in\mathbb Z/\pi(q)\mathbb Z:\ q\mid\varphi(F_m)\ \text{for every integer }m\ge 1\text{ with }m\equiv r\pmod{\pi(q)}\,\bigr\}.
    $$
