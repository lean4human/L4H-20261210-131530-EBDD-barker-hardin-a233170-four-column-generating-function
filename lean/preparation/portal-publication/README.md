# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for Hardin’s four-column arrays (OEIS A233170)

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of $n\times4$ arrays with entries in $\{0,1,2,3,4,5\}$ satisfying these rules.
    
    - The upper-left entry is $0$.
    - For each horizontally adjacent pair and each adjacent pair along either diagonal direction, the two entries are different and their sum is different from $5$.
    - In row-major order, every occurrence of $2$, $3$ or $4$ has an earlier $1$, and every occurrence of $3$ has an earlier $2$.
    
    Does the following identity hold in the ring of formal power series $\mathbb{Q}[[x]]$?
    
    $$
    \sum_{n\ge 1} a(n)x^n=\frac{2x(5-240x+2048x^2)}{(1-16x)(1-112x+1024x^2)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233170 (5 December 2013), NAME and OFFSET. Colin Barker, empirical generating function, FORMULA (10 October 2018), as recorded in revision 10. TrureTuring bibliographic key hardin2013a233170.

## Definitions and assumptions

    The neighbour restrictions apply to consecutive columns in a row and to columns one step apart in consecutive rows. Each array that meets the rules is counted once. The order requirements are conditional on the corresponding entries occurring. The series starts at $n=1$ and has zero constant coefficient. The denominator has constant coefficient $1$, so the fraction denotes a formal power series.
