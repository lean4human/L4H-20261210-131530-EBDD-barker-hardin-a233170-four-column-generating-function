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

## Source attribution

Authors: Colin Barker

Location: OEIS A233170, revision 10, FORMULA, the second line beginning “Empirical g.f.”, credited to Colin Barker on 10 October 2018. The NAME and OFFSET (1,1) give the array definition and starting index.

R. H. Hardin defined and tabulated the array count in 2013. Colin Barker recorded the conjectural generating function in 2018. The TrureTuring theorem D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233170DiagonalStrip.result at 1161e97e2525bf5f234321685d4420c8c52f30a4 proves the full formal power series identity for that literal count.

R. H. Hardin 于 2013 年定义该数组计数并给出数表。Colin Barker 于 2018 年给出经验生成函数。TrureTuring 在固定提交 1161e97e2525bf5f234321685d4420c8c52f30a4 中的上述定理针对该直接计数证明了完整的形式幂级数恒等式。

Previous manuscript commit: `f0f2f8a400c7126efc17016d29eb095b8089781f`

## 中文题面

对每个正整数 $n$，设 $a(n)$ 为满足下列规则的 $n\times4$ 数组的个数，数组元素取自 $\{0,1,2,3,4,5\}$。

- 左上角元素为 $0$。
- 任意一对水平相邻、主对角方向相邻或副对角方向相邻的元素互不相等，且两数之和不等于 $5$。
- 按逐行从左至右的顺序读取时，每个 $2$、$3$ 或 $4$ 的前面都出现过 $1$，每个 $3$ 的前面还出现过 $2$。

在有理系数形式幂级数环 $\mathbb{Q}[[x]]$ 中，以下恒等式是否成立？

$$
\sum_{n\ge 1} a(n)x^n=\frac{2x(5-240x+2048x^2)}{(1-16x)(1-112x+1024x^2)}.
$$
