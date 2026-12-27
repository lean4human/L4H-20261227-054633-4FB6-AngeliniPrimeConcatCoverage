# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Angelini’s prime concatenation sequence contain every positive integer?

## Original statement

    Start with $a(1)=1$. At each step take the smallest unused positive integer that gives a prime when written immediately before or after the previous term in decimal. Does every positive integer $k$ occur as $a(n)$ for some $n\ge1$?

## Source or original work

    Eric Angelini proposed the permutation conjecture on August 14, 2013. N. J. A. Sloane recorded the question six days later. Alois P. Heinz corrected and extended the table. The continuation arguments by Eric M. Schmidt and N. J. A. Sloane concern the availability of further choices.

## Definitions and assumptions

    For positive integers $x,y$, let $d(y)$ be the number of digits of $y$ in base ten. Write
    $$C(x,y)=x\cdot10^{d(y)}+y.$$
    Use ordinary decimal expansions without leading zeros. Put $a(1)=1$. For $n\ge2$, take $a(n)$ to be the least positive integer $m$ absent from $a(1),\ldots,a(n-1)$ for which at least one of
    $$C(a(n-1),m),\qquad C(m,a(n-1))$$
    is prime. Both may be prime. Minimize $m$ itself.
