# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Least Diophantine exponent in Peltomäki’s restricted spectrum

## Original statement

    For each integer $d\ge 2$, let $X_d$ be the set of regular episturmian words of period $d$. Write $(a_k)_{k\ge 1}$ for the partial quotients of the word under consideration and put
    $$
    K(d)=\bigl\{\operatorname{dio}(t)\mid t\in X_d,\ \ d=2\ \text{or}\ \limsup_{k\to\infty}a_k\ge 3\bigr\},
    $$
    where the disjunction is a condition on words in $X_d$.
    
    Determine the least element of $K(d)$ for every $d\ge 2$. Give the value in terms of $d$, prove that it bounds every element of $K(d)$ from below, and show that an eligible word attains it. If for some $d$ the spectrum has no least element, prove nonexistence for that $d$.

## Source or original work

    Jarkko Peltomäki (2024). Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics. DOI 10.1016/j.ejc.2024.103942. Section Eight, first part of Question Eight dot Six, page forty-six of the third arXiv version.

## Definitions and assumptions

    A directive word is written in maximal constant blocks $\Delta=x_1^{a_1}x_2^{a_2}\cdots$, where $a_k\ge 1$ and $x_k\ne x_{k+1}$. The partial quotients are the block lengths $a_k$. The directive word is regular of period $d$ if the first $d$ block letters are pairwise distinct and the sequence of block letters is $(x_1\cdots x_d)^\omega$. In particular, the condition on the partial quotients is automatic for $d=2$. For larger $d$, it requires $a_k\ge 3$ for infinitely many $k$.
    
    Writing $\Delta=y_1y_2\cdots$ letter by letter, set $u_1=\varepsilon$ and let $u_{k+1}$ be the shortest palindrome with prefix $u_k y_k$. The standard episturmian word directed by $\Delta$ is the limit of these prefixes. A word is episturmian with directive $\Delta$ if it has the same set of finite factors as that standard word.
    
    The Diophantine exponent $\operatorname{dio}(t)$ is the supremum, allowing $+\infty$, of real $\rho$ for which there are arbitrarily long prefixes $UV^e$ of $t$ with $V$ nonempty, $e\ge 1$, and $|UV^e|/|UV|\ge\rho$. A fractional power consists of whole copies of $V$ followed by a prefix of $V$.
