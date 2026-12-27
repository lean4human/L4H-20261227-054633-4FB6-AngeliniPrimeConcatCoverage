# Does Angelini’s prime concatenation sequence contain every positive integer?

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Eric Angelini’s conjecture on a greedy sequence of prime concatenations

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A228/A228323.seq

Paper 6b308f13f6c818d49fc849ea / 5 / root

SHA-256: f528317d32d71f00254af7b9ac5c7acafc81765e02773905c871c30902274e81

N. J. A. Sloane, OEIS A228323, revision thirty-nine, lines five and six, the selection rule and the question about every number.

%N A228323 a(1)=1; thereafter a(n) is the smallest number m not yet in the sequence such that at least one of the concatenations a(n-1)||m or m||a(n-1) is prime.
%C A228323 Does every number appear in the sequence?
