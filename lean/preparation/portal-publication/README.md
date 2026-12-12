# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s interval edge-coloring span for seven-clique-free graphs at orders indivisible by three

## Original statement

    For every integer $n\ge 2$ with $3\nmid n$, let
    
    $$B(n)=\begin{cases}1 & n=2,\\4 & n=4,\\\lfloor(5n-9)/3\rfloor & n\ne 2,4.\end{cases}$$
    
    Every interval edge-coloring of a finite simple graph on exactly $n$ vertices with at least one edge and no clique on seven vertices has span at most $B(n)$. At each such order $n$, some graph satisfying these conditions admits an interval edge-coloring of span $B(n)$. Equivalently, $M_6(n)=B(n)$ for $n\equiv 1,2\pmod{3}$.

## Source or original work

    Yu-Chia Lin, The Takagi Function and the Maximum Span of Interval Edge-Colorings, arXiv:2612.05310v1 (3 December 2026), DOI 10.48550/arXiv.2612.05310. The closing paragraph of Section 11 asks for the remaining nondivisible cases of the clique-restricted maximum span. This entry covers clique number at most six and orders indivisible by three. Theorem 10.2 gives the general upper bound and establishes equality for the divisible even orders. The cited Trureturing theorem gives the maximum for the restricted question. The paper separately asks an unrestricted odd-order equality question.

## Definitions and assumptions

    An interval edge-coloring of span $w$ assigns colors to edges from $\{1,\ldots,w\}$, uses every color, and gives the edges incident with each nonisolated vertex distinct colors forming a consecutive interval of integers. Isolated vertices count toward $n$ and impose no condition. Disconnected graphs are allowed. $M_6(n)$ is the maximum of the attainable spans under the stated graph conditions.
