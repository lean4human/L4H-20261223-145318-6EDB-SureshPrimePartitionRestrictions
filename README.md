# Coprimality and parity restrictions for partitions with prime sum plus product

## Original statement

Let $n$ be a positive integer. For each unordered partition of $n$ into distinct positive integers, let $P$ be the product of its parts. Write $a(n)$ for the number of such partitions with $n+P$ prime.

For every partition into distinct parts, if an integer $d>1$ divides both $n$ and $P$, it divides $n+P$ and is strictly smaller than that sum, which is therefore composite. Every part of a counted partition is coprime to $n$. If $n$ is even, every counted partition has an even number of parts, all odd. If $n>1$ is odd, every counted partition has at least one even part.

Let $b(n)$ count all unordered partitions of $n$ into positive integers coprime to $n$, allowing repetitions. Then $a(n)\le b(n)$.

## Source or original work

Akash Suresh gives these restrictions in OEIS A401145. The comparison count is Leroy Quet’s A057562.

## Definitions and assumptions

All inputs are positive integers. Order is ignored. Every part is positive and used once in a distinct partition.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Distinct partitions with a prime sum plus product

https://raw.githubusercontent.com/oeis/oeisdata/de48538e52019dc132e250666b0d677b40045ceb/seq/A401/A401145.seq

Paper 6b2b816f48baa47a9b8b3ca6 / 5 / root

SHA-256: ab3c87c0115cd1198cbbee3139a358dd3899da689f23791ca24e52990890a418

OEIS A401145, revision eleven, lines five to seven and nine. Restrictions on each partition and comparison with A057562.

%N A401145 Number of partitions of n into distinct parts such that n plus the product of the parts is prime.
%C A401145 If d > 1 divides both n and the product of the parts, then d divides n + product, which exceeds d, so n + product is composite. Hence only partitions into distinct parts that are all relatively prime to n can be counted.
%C A401145 For even n, the case d = 2 shows that only partitions into distinct odd parts (necessarily an even number of them) can be counted. For odd n > 1 there is a separate parity restriction: if the product were odd, n + product would be even and greater than 2, so at least one even part is required (in addition to all parts being relatively prime to n).
%C A401145 For n = 1 the only partition is 1 itself, giving 1 + 1 = 2, which is prime, so a(1) = 1.
%C A401145 Consequently a(n) <= A057562(n), the number of partitions of n into parts (not necessarily distinct) that are all relatively prime to n.
