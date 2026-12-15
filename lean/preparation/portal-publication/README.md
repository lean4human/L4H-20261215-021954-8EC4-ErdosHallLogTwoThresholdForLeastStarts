# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Hall’s conjecture on all logarithmic savings below the natural logarithm of two (E394)

## Original statement

    For positive integers $k,n$, let $t_k(n)$ be the least positive integer $m$ for which
    $$
    n\mid\prod_{j=0}^{k-1}(m+j).
    $$
    
    For a real cutoff $x\ge 1$, write $S_k(x)=\sum_{1\le n\le x}t_k(n)$, with integer $n$.
    
    Is it true that for every fixed real $\alpha<\log 2$,
    $$
    \frac{S_2(x)}{x}=O\!\left(\frac{x}{(\log x)^\alpha}\right)
    \quad\text{as }x\to+\infty?
    $$

## Source or original work

    Paul Erdős and Richard R. Hall, On some unconventional problems on the divisors of integers, Journal of the Australian Mathematical Society, Series A 25 (1978), 479–485. Section 2, printed p. 481, the strengthening immediately after Theorem 3.

## Definitions and assumptions

    The logarithm is natural. The implied constant and threshold may depend on $\alpha$. The Lean target uses the equivalent bound on $S_2(x)$ obtained by multiplying by $x$.

## Source attribution

Authors: Paul Erdős, Richard R. Hall

Location: 第 2 节，印本第 481 页，定理 3 后的加强猜想。

Erdős 和 Hall 提出大 O 加强猜想。Mira Leung 形式化证明三分之二指数处的下界并否证小 o 表述。取三分之二与二的自然对数之间的指数即可否证原刊加强猜想。

Previous manuscript commit: `ab2a1213d52550058f148ef6463408298036b86a`

## 中文题名

埃尔德什–霍尔关于二的自然对数以下所有对数节省指数的猜想（E394）

## 中文题面

对正整数 $k,n$，令 $t_k(n)$ 为满足下列整除条件的最小正整数 $m$。
$$
n\mid\prod_{j=0}^{k-1}(m+j).
$$

对实数截点 $x\ge 1$，记 $S_k(x)=\sum_{1\le n\le x}t_k(n)$，其中 $n$ 取整数。

是否对每个固定实数 $\alpha<\log 2$ 都有
$$
\frac{S_2(x)}{x}=O\!\left(\frac{x}{(\log x)^\alpha}\right)
\quad(x\to+\infty)?
$$

## 中文假设

$\log$ 表示自然对数。大 O 的常数和阈值可以依赖于 $\alpha$。Lean 目标写成乘以 $x$ 后的等价总和上界。

## 中文来源说明

保罗·埃尔德什、理查德·R. 霍尔，《关于整数约数的若干非常规问题》，《澳大利亚数学会会刊》A 辑第 25 卷（1978 年），第 479–485 页。 第 2 节，印本第 481 页，定理 3 后的加强猜想。
