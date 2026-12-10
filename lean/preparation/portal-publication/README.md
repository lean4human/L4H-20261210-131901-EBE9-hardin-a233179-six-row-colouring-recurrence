# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s six-row six-colour recurrence (OEIS A233179)

## Original statement

    For a positive integer $n$, let $a(n)$ count the $6\times n$ arrays $A$ with entries in $\{0,1,2,3,4,5\}$ satisfying the following conditions.
    
    - The top-left entry is $A(0,0)=0$.
    - For consecutive columns $j,j+1$ and rows $r,s$ with $|r-s|\le 1$, the entries $A(r,j)$ and $A(s,j+1)$ are distinct and their sum is different from $5$. Pairs within a single column have no adjacency restriction.
    - In row-major order, with rank $rn+j$ for cell $(r,j)$, each occurrence of $2$, $3$, or $4$ has an earlier $1$, and each occurrence of $3$ has an earlier $2$. Colours may be absent.
    
    Is Hardin’s empirical recurrence valid for every integer $n>25$? The equality is taken in $\mathbb{Z}$.
    
    $$a(n)=\sum_{k=1}^{24}c_k\,a(n-k).$$
    
    | Lag $k$ | Coefficient $c_k$ |
    | --- | --- |
    | $1$ | $448$ |
    | $2$ | $421888$ |
    | $3$ | $-95682560$ |
    | $4$ | $-48586817536$ |
    | $5$ | $7696581394432$ |
    | $6$ | $2219020623282176$ |
    | $7$ | $-331924968239529984$ |
    | $8$ | $-45544058606667694080$ |
    | $9$ | $7676565708838105251840$ |
    | $10$ | $384720682715267981115392$ |
    | $11$ | $-90389119748153097756606464$ |
    | $12$ | $-732939612340266155036901376$ |
    | $13$ | $559176850836005482125888323584$ |
    | $14$ | $-7028965514623047698676841447424$ |
    | $15$ | $-1887473560557987165955670813966336$ |
    | $16$ | $44169859058027396737075939400220672$ |
    | $17$ | $3500683050361467360162023730212503552$ |
    | $18$ | $-101555160700421718306247628235154128896$ |
    | $19$ | $-3466958920006006825501354764976208740352$ |
    | $20$ | $108207134224866861549607317549181730553856$ |
    | $21$ | $1701156622829501613469275506203267231121408$ |
    | $22$ | $-52659376845749069097884147249280994259238912$ |
    | $23$ | $-315694924216699133847365011797178367569035264$ |
    | $24$ | $9366312983382861719445001674512311832511774720$ |

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233179 (entry dated 5 December 2013), FORMULA (%F).

## Definitions and assumptions

    Rows and columns are indexed from zero. In Lean the recurrence is written at index $m+26$ for every natural number $m$, which ranges over exactly the indices $n>25$.
