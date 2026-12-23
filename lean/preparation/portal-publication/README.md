# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Coprimality and parity restrictions for partitions with prime sum plus product

## Original statement

    Let $n$ be a positive integer. For each unordered partition of $n$ into distinct positive integers, let $P$ be the product of its parts. Write $a(n)$ for the number of such partitions with $n+P$ prime.
    
    For every partition into distinct parts, if an integer $d>1$ divides both $n$ and $P$, it divides $n+P$ and is strictly smaller than that sum, which is therefore composite. Every part of a counted partition is coprime to $n$. If $n$ is even, every counted partition has an even number of parts, all odd. If $n>1$ is odd, every counted partition has at least one even part.
    
    Let $b(n)$ count all unordered partitions of $n$ into positive integers coprime to $n$, allowing repetitions. Then $a(n)\le b(n)$.

## Source or original work

    Akash Suresh gives these restrictions in OEIS A401145. The comparison count is Leroy Quet’s A057562.

## Definitions and assumptions

    All inputs are positive integers. Order is ignored. Every part is positive and used once in a distinct partition.
