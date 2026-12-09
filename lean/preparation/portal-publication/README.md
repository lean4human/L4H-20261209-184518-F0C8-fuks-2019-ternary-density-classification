# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fukś–Procyk Conjecture 1 on Non-Symmetric Interval-Wise Density Classification for Ternary Cellular Automata

## Original statement

    Does every periodic ternary configuration $x$ of positive length $L$ that initially has at least one site in state $0$ satisfy all three implications below after $L$ applications of $F$ followed by $L$ applications of $G$?
    
    $$
    \begin{aligned}
    \rho(x)\in[0,2/3) &\ \Longrightarrow\ G^L(F^L(x))=0^L,\\
    \rho(x)\in(2/3,3/4) &\ \Longrightarrow\ G^L(F^L(x))=1^L,\\
    \rho(x)\in(3/4,1) &\ \Longrightarrow\ G^L(F^L(x))=2^L.
    \end{aligned}
    $$

## Source or original work

    Henryk Fukś and Roman Procyk. Explorations of Ternary Cellular Automata and Ternary Density Classification Problems. Acta Phys. Pol. B Proc. Suppl. 12(1) (2019), 75–89. DOI 10.5506/APhysPolBSupp.12.75. arXiv:2002.08924v1, 20 February 2020. arXiv:2002.08924v1, §7, Conjecture 1, PDF p. 12. The closing paragraph of §7 on PDF p. 14 explicitly leaves the assertion as a conjecture.

## Definitions and assumptions

    Let $L$ be a positive integer. A periodic configuration $x$ assigns a state in $\{0,1,2\}$ to each index in $\mathbb{Z}/L\mathbb{Z}$. Its initial density is
    $$
    \rho(x)=\frac{1}{2L}\sum_{i=0}^{L-1}x_i.
    $$
    The local rule with Wolfram number $N$ is
    $$
    f_N(a,b,c)=\left\lfloor\frac{N}{3^{9a+3b+c}}\right\rfloor\bmod 3.
    $$
    Its global map updates all sites simultaneously by applying $f_N$ to $(x_{i-1},x_i,x_{i+1})$ at site $i$, with indices taken modulo $L$. Let $F$ and $G$ be the global maps with Wolfram numbers $6478767664173$ and $7580606234490$, respectively. Write $k^L$ for the constant configuration in state $k$.
