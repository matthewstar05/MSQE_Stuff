# ECON 5030 Final Study Guide

The **Original question** is transcribed from the 2026 midterm or Problem Sets 1–4, including the original numbering. Line breaks and typesetting are adapted for this guide. Read the **Walkthrough** to see the reasoning, then use **What to write** as the concise exam response. It keeps the necessary proof, calculations, and graph labels.

### Start here

The syllabus describes the final as **comprehensive** and worth **40%**. The priorities below come from your December 10 review notes and the midterm. The [December 13 Canvas check](Announcements/announcements.md) found course materials through PS4 and the midterm.

| If the question asks you to… | Start with |
| --- | --- |
| Rank bundles, justify a representation, or find demand | [1. Preferences and utility](#1-preferences-and-utility) |
| Value a lottery or compute a certainty equivalent | [2. Choice under risk](#2-choice-under-risk) |
| Draw the matrix, mark best responses, mix, or work backward | [3. Normal form and timing](#3-normal-form-timing-and-solution-concepts) |
| Explain where the gains from trade go | [4. Market games, efficiency, and equity](#4-market-games-efficiency-and-equity) |
| Find quantities, price, and deadweight loss | [5. Cournot](#5-cournot-firms-choose-quantities) |
| Compare with competition or explain the welfare theorem | [6. Competition and the welfare theorem](#6-competition-and-the-first-welfare-theorem) |
| Find the patience required to sustain collusion | [7. Repeated games and collusion](#7-repeated-games-and-collusion) |
| Construct a type-contingent strategy and find a Bayesian equilibrium | [8. Bayesian games](#8-incomplete-information-and-bayesian-games) |
| Explain truth telling, participation, or the revelation principle | [9. Mechanism design](#9-mechanism-design) |
| Price a two-part tariff or screen customers | [10. Price discrimination](#10-price-discrimination-and-two-part-tariffs) |

### Find an original course question

| Source problem | Topic | Prompt and answer |
| --- | --- | --- |
| Midterm Q1 (1.1–1.3) | Lexicographic completeness, transitivity, no utility | [Chapter 1: Midterm Q1](#worked-example-2026-midterm-question-1-lexicographic-preferences) |
| Midterm Q2 (2.1–2.5) | Sequential ($2\times 4$, SPNE, Pareto) & simultaneous ($2\times 2$, mixed NE) | [Chapter 3: Midterm Q2](#worked-example-2026-midterm-question-2-sequential-and-simultaneous) |
| Midterm Q3 (3.1–3.5) | Cournot duopoly ($C=q_i^2$, BRs, sequential $MC$, CS/PS/TS/DWL) | [Chapter 5: Midterm Q3.1–3.5](#worked-example-2026-midterm-question-3-parts-3135) |
| Midterm Q3 (3.6a–3.6b) | Competitive benchmark vs. fixed endowment $Q=8$ | [Chapter 6: Midterm Q3.6](#worked-example-2026-midterm-question-3-parts-36a-and-36b) |
| PS1 Q1–Q3 | Properties of $\succ,\sim$, finite choice set & utility, $[0,1]^2$ | [Chapter 1: PS1 Q1–Q3](#worked-examples-problem-set-1--axioms-and-utility-q1q3) |
| PS1 Q4–Q5 | Cobb-Douglas & perfect-complements demand, convexity | [Chapter 1: PS1 Q4–Q5](#worked-examples-problem-set-1--consumer-demand-q4q5) |
| PS2 Q1–Q5 | IDSDS, $2\times 9$ tree/matrix, Matching Pennies, lab $M$, $3\times 8$ SPNE | [Chapter 3: PS2 Q1–Q5](#worked-examples-problem-set-2--all-five-problems) |
| PS3 Q1–Q2 | Duopoly & $n$-firm Cournot with $C=cq_i^2/2$ | [Chapter 5: PS3 Q1–Q2](#worked-examples-problem-set-3--cournot-with-quadratic-cost-q1q2) |
| PS3 Q3 (2.a–2.d) | Differentiated Cournot ($P_i=18-q_i-\gamma q_j$) | [Chapter 5: PS3 Q3](#worked-example-problem-set-3--differentiated-cournot-q3) |
| PS3 Q4 (1–7) | Bertrand with $c(q_i)=q_i^2/2$, rectangular demand, mixed CDF | [Chapter 5: PS3 Q4](#worked-example-problem-set-3--bertrand-with-increasing-marginal-cost-q4) |
| PS4 Sec. 2 (1.a–1.b) | Repeated Cournot collusion ($\beta^*=9/17$ and general $n$) | [Chapter 7: PS4 Sec. 2](#worked-example-problem-set-4-part-2--repeated-cournot-collusion) |
| PS4 Sec. 3 (1.a–1.d) | 1st-degree, pooling, 2nd-degree tariffs, value of info | [Chapter 10: PS4 Sec. 3](#worked-examples-problem-set-4-part-3--two-part-tariffs) |
| PS4 Sec. 4 (2.11–2.14) | Bayesian definitions, tree, $2\times 4$ ex ante table, all BNE | [Chapter 8: PS4 Sec. 4](#worked-example-problem-set-4-part-4--bayesian-game-211214) |

**Short on study time?** The review notes flag Bayesian normal form, market games, Cournot, collusion, competitive efficiency, the revelation principle, and price discrimination. Start with the worked problems in Chapters 5 and 7–10, then draw the midterm game matrix in Chapter 3 from memory.

### When you get stuck

> Write what each decision-maker **chooses**, what they **know at the time**, and what each outcome **pays**. Those three lines usually give you the objective, the strategy set, and the first calculation.

[Exam-day checklist and course files](#exam-day-checklist-and-course-files)

## 1. Preferences and utility

> Given a person’s ranking of options, what can we say about whether a best option exists and whether numbers can represent that ranking?

**Course references.** Notes 2.1–2.2, Problem Set 1 (Q1–Q5), 2026 Midterm Question 1 (1.1–1.3).

### Start with the notation

A **bundle** $x=(x_1,x_2)$ records quantities of two goods. A preference relation $\succeq$ compares options in a choice set $X$. The notation $x\succeq y$ means “$x$ is at least as good as $y$.” The strict relation $x\succ y$ means “$x\succeq y$ and not $y\succeq x$” ($x$ is strictly better than $y$). Indifference, $x\sim y$, means “both $x\succeq y$ and $y\succeq x$.”

A utility function $u:X\to\mathbb{R}$ represents the preference if
$$x\succeq y \quad\Longleftrightarrow\quad u(x)\geq u(y).$$
The number is an ordinal label for the ranking. If $u(x)=12$ and $u(y)=6$, this says $x$ is preferred to $y$. Only the order matters, so any strictly increasing transformation of $u$ represents the same preference.

### Test the preference assumptions

- **Complete:** any two options can be compared. For all $x,y\in X$, either $x\succeq y$ or $y\succeq x$ (possibly both).
- **Transitive:** rankings do not cycle. For all $x,y,z\in X$, if $x\succeq y$ and $y\succeq z$, then $x\succeq z$.
- **Continuous:** small changes in a bundle do not cause a discontinuous jump in ranking. Formally, for every $x\in X$, the upper contour set $\{y\in X : y\succeq x\}$ and lower contour set $\{y\in X : x\succeq y\}$ are closed in $X$ (equivalently, if $x^n\to x$ and $x^n\succeq y$ for all $n$, then $x\succeq y$, and likewise for $\preceq$).

Completeness and transitivity are enough to guarantee a nonempty choice set and a utility representation when $X$ is finite. On an uncountable set such as $[0,1]^2$, additional structure such as continuity is needed (Debreu’s theorem). For standard continuous consumer choice, continuity plus a compact budget set ensures a maximum exists.

### Worked examples: Problem Set 1 — axioms and utility (Q1–Q3)

#### PS1 Q1: Properties of $\succ$ and $\sim$

> **Original question**

**1.** Assume that $\succeq$ is complete and transitive on $X$. Show the following properties must hold for $\sim$ and $\succ$.

(a) $x\succ x$ never holds,

(b) if $x\succ y$ and $y\succ z$, then $x\succ z$,

(c) $x\sim x$ for all $x$,

(d) if $x\sim y$ and $y\sim z$, then $x\sim z$,

(e) if $x\sim y$, then $y\sim x$,

(f) if $x\succ y$ and $y\succeq z$, then $x\succ z$.

> **Walkthrough**

Assume $\succeq$ is complete and transitive on $X$. Each property follows directly from the definitions of $x\succ y$ ($x\succeq y$ and not $y\succeq x$) and $x\sim y$ ($x\succeq y$ and $y\succeq x$).

- **(a) $x\succ x$ never holds.** By definition, $x\succ x$ requires both $x\succeq x$ and not $x\succeq x$, a contradiction. (Completeness applied to $(x,x)$ gives $x\succeq x$, so the second condition always fails.)
- **(b) If $x\succ y$ and $y\succ z$, then $x\succ z$.** From the definitions, $x\succeq y$ and $y\succeq z$, so transitivity gives $x\succeq z$. It remains to show not $z\succeq x$. Suppose for contradiction that $z\succeq x$. Combined with $x\succeq y$, transitivity implies $z\succeq y$, contradicting $y\succ z$. Hence not $z\succeq x$, so $x\succ z$.
- **(c) $x\sim x$ for all $x$.** Applying completeness to the pair $(x,x)$ gives $x\succeq x$. Writing this twice supplies both $x\succeq x$ and $x\succeq x$, which is the definition of $x\sim x$ (reflexivity).
- **(d) If $x\sim y$ and $y\sim z$, then $x\sim z$.** We have $x\succeq y$, $y\succeq x$, $y\succeq z$, and $z\succeq y$. Transitivity on $x\succeq y$ and $y\succeq z$ yields $x\succeq z$; transitivity on $z\succeq y$ and $y\succeq x$ yields $z\succeq x$. Therefore $x\sim z$.
- **(e) If $x\sim y$, then $y\sim x$.** The statement $x\sim y$ means $x\succeq y$ and $y\succeq x$, which are the exact same two statements defining $y\sim x$ (symmetry).
- **(f) If $x\succ y$ and $y\succeq z$, then $x\succ z$.** Since $x\succeq y$ and $y\succeq z$, transitivity gives $x\succeq z$. Suppose for contradiction that $z\succeq x$. Then $y\succeq z$ and $z\succeq x$ give $y\succeq x$ by transitivity, contradicting $x\succ y$. Thus not $z\succeq x$, so $x\succ z$.

> **What to write**

Throughout, $x\succ y$ means $x\succeq y$ and not $y\succeq x$. Indifference means $x\sim y$ exactly when $x\succeq y$ and $y\succeq x$.

(a) $x\succ x$ would require $x\succeq x$ and not $x\succeq x$ at the same time, a contradiction.

(b) Transitivity gives $x\succeq z$. If $z\succeq x$, then $z\succeq x\succeq y$ implies $z\succeq y$, contradicting $y\succ z$. Hence not $z\succeq x$, so $x\succ z$.

(c) Completeness applied to $(x,x)$ gives $x\succeq x$, so $x\succeq x$ in both directions. Thus $x\sim x$.

(d) From $x\sim y$ and $y\sim z$, transitivity gives $x\succeq z$ and $z\succeq x$. Thus $x\sim z$.

(e) The two statements in $x\sim y$ are the same two statements in reverse order in $y\sim x$.

(f) Transitivity of $x\succeq y\succeq z$ gives $x\succeq z$. If $z\succeq x$, then $y\succeq z\succeq x$, contradicting not $y\succeq x$ from $x\succ y$. Therefore $x\succ z$.

#### PS1 Q2: Existence and indifference of optimal choices on $X=\{a,b,c,d\}$

> **Original question**

**2.** Take the set $X=\{a,b,c,d\}$. Suppose that $\succeq$ is complete and transitive on $X$.

(a) Prove that the set of optimal choices
$$C(X,\succeq)=\{x\in X:x\succeq y\text{ for all }y\in X\}$$
is non-empty.

(b) Prove that $x\sim y$ for all $x,y\in C(X,\succeq)$.

> **Walkthrough**

Suppose $\succeq$ is complete and transitive on $X=\{a,b,c,d\}$, and define the optimal choice set
$$C(X,\succeq)=\{x\in X : x\succeq y\text{ for all }y\in X\}.$$

- **(a) Prove $C(X,\succeq)\neq\emptyset$.** Construct an optimal element by pairwise tournament comparisons:
  1. Compare $a$ and $b$. By completeness, either $a\succeq b$ or $b\succeq a$. Let $w_2\in\{a,b\}$ be the weakly preferred element (and $w_2\succeq w_2$ by completeness), so $w_2\succeq a$ and $w_2\succeq b$.
  2. Compare $w_2$ and $c$. By completeness, pick $w_3\in\{w_2,c\}$ weakly preferred to the other. If $w_3=w_2$, then $w_3\succeq a,b,c$. If $w_3=c$, then $c\succeq w_2$, so transitivity with $w_2\succeq a$ and $w_2\succeq b$ yields $c\succeq a$ and $c\succeq b$ (plus $c\succeq c$). Either way, $w_3\succeq y$ for all $y\in\{a,b,c\}$.
  3. Compare $w_3$ and $d$ and let $w_4\in\{w_3,d\}$ be the weakly preferred element. By the same transitivity step, $w_4\succeq y$ for all $y\in X$. Thus $w_4\in C(X,\succeq)$, so $C(X,\succeq)\neq\emptyset$.
  *(Alternative proof by contradiction: if $C(X,\succeq)=\emptyset$, every element is strictly beaten by some other element, yielding an infinite strict chain $x_1\prec x_2\prec x_3\prec\cdots$; because $X$ has only 4 elements, some $x_i$ repeats, giving $x_i\succ x_i$ by Q1(b) and contradicting Q1(a).)*
- **(b) Prove $x\sim y$ for all $x,y\in C(X,\succeq)$.** Let $x,y\in C(X,\succeq)$. Since $x$ is optimal over all of $X$, $x\succeq y$. Since $y$ is optimal over all of $X$, $y\succeq x$. By definition of indifference, $x\sim y$.

> **What to write**

(a) Compare $a$ and $b$. By completeness, one of them is weakly preferred to the other. Call the preferred alternative $w_2$. Compare $w_2$ with $c$, and call the preferred alternative $w_3$. Then $w_3$ is weakly preferred to $a,b,c$ by transitivity. Compare $w_3$ with $d$ and let $w_4$ be the preferred alternative. By transitivity, $w_4\succeq y$ for every $y\in X$. Thus $w_4\in C(X,\succeq)$ and $C(X,\succeq)\ne\emptyset$.

(b) Let $x,y\in C(X,\succeq)$. Optimality of $x$ implies $x\succeq y$. Optimality of $y$ implies $y\succeq x$. Therefore $x\sim y$.

#### PS1 Q3: Utility representation on a finite set vs. $[0,1]^2$

> **Original question**

**3.** Take the set $X=\{a,b,c,d\}$.

(a) Prove that if $\succeq$ is complete and transitive on $X$, then there exists a function $u:X\to\mathbb R$ that represents the preferences $\succeq$ on $X$.

(b) Explain why we need an additional assumption to get a utility representation if $X'=[0,1]^2$. Give an example of preferences that are complete and transitive on $X'$ that cannot be represented by a utility function.

> **Walkthrough**

- **(a) Prove $\succeq$ on $X=\{a,b,c,d\}$ has a utility representation $u:X\to\mathbb{R}$.** Two clean constructions both work on any finite set:
  - *Method 1 (indifference classes, official AK):* By Q1(c)–(e), $\sim$ is reflexive, symmetric, and transitive, so it is an equivalence relation partitioning $X$ into disjoint indifference classes. Completeness and transitivity linearly order these finitely many classes from worst to best as $E_1,\ldots,E_K$ ($1\le K\le 4$). Define $u(x)=k$ if $x\in E_k$. Then $x\succeq y$ holds if and only if $x$’s class is weakly above $y$’s class, i.e., $u(x)\ge u(y)$.
  - *Method 2 (lower contour set count):* Define $L(x)=\{z\in X : x\succeq z\}$ and $u(x)=|L(x)|$, the number of alternatives weakly worse than $x$. If $x\succeq y$, then any $z\in L(y)$ satisfies $y\succeq z$, so transitivity gives $x\succeq z$ ($L(y)\subseteq L(x)$), hence $u(x)\ge u(y)$. Conversely, if not $x\succeq y$, completeness implies $y\succ x$, so $L(x)\subseteq L(y)$ while $y\in L(y)$ and $y\notin L(x)$, giving $L(x)\subsetneq L(y)$ and $u(x)<u(y)$. Contrapositively, $u(x)\ge u(y)\implies x\succeq y$.
- **(b) Why an extra assumption is needed on $X'=[0,1]^2$.** Counting elements or classes works on finite (or countable) sets, whereas $[0,1]^2$ is uncountable. Without **continuity** (closed upper and lower contour sets), completeness and transitivity allow too many strictly ranked levels to embed into $\mathbb{R}$. **Lexicographic preferences** on $[0,1]^2$ provide the canonical counterexample, proved in full directly below in Midterm Q1.

> **What to write**

(a) Indifference is an equivalence relation, so it partitions the four alternatives into indifference classes. Completeness and transitivity rank the classes from worst to best. List them $E_1,\ldots,E_K$ in that order, and define $u(x)=k$ whenever $x\in E_k$. Then $x\succeq y$ exactly when the class of $x$ is at least as high as the class of $y$, which is exactly $u(x)\ge u(y)$. Thus $u$ represents $\succeq$.

(b) On an infinite set, completeness and transitivity alone do not guarantee a real-valued utility representation. Continuity is a standard additional assumption. Use lexicographic preferences on $[0,1]^2$: compare the first coordinate first, and compare the second coordinate only if the first coordinates tie. These preferences are complete and transitive.

To prove that no real-valued representation exists, suppose $u$ represents them. For each $t\in[0,1]$, $(t,1)\succ(t,0)$, so the interval $I_t=(u(t,0),u(t,1))$ is nonempty. If $t<t'$, then $(t',0)\succ(t,1)$, so $u(t',0)>u(t,1)$. Thus $I_t$ and $I_{t'}$ are disjoint. Every nonempty open interval contains a rational, so the uncountably many disjoint intervals would require uncountably many distinct rational numbers. This is impossible. Therefore no real-valued utility represents these preferences.

### Worked example: 2026 Midterm Question 1 (lexicographic preferences)

> **Original question**

**1 Preferences**

Consider an agent with preferences over $X=[0,1]\times[0,1]$ defined as follows: For all $x,x'\in X$,

$$
\begin{aligned}
x &\succ x' \text{ if } x_1>x_1'\\
x &\succ x' \text{ if } x_1=x_1' \text{ and } x_2>x_2'
\end{aligned}
$$

**1.1** Write the definition of complete preferences clearly demonstrate that these preferences are (or are not) complete on $X$.

**1.2** Write the definition of transitive preferences clearly demonstrate are or are not transitive on $X=\mathbb R^2$.

**1.3** Does a utility function exist that represents these preferences on $X$? Clearly explain your answer.

> **Walkthrough**

#### 1.1 Completeness on $X=[0,1]\times[0,1]$

**Definition.** A preference relation $(\succeq,X)$ is **complete** if for all $x,y\in X$, either $x\succeq y$ or $y\succeq x$ (or both).

**Proof.** Consider any $x=(x_1,x_2)$ and $y=(y_1,y_2)$ in $X$. Because the real numbers are completely ordered, exactly one of three cases holds:

1. $x_1>y_1$, in which case $x\succ y$ (hence $x\succeq y$).
2. $y_1>x_1$, in which case $y\succ x$ (hence $y\succeq x$).
3. $x_1=y_1$. Comparing the second coordinates, either $x_2>y_2$ (so $x\succ y$), $y_2>x_2$ (so $y\succ x$), or $x_2=y_2$ (so $x=y$ and $x\sim y$, meaning $x\succeq y$ and $y\succeq x$).

In every case either $x\succeq y$ or $y\succeq x$, so the relation is complete.

#### 1.2 Transitivity on $X=\mathbb{R}^2$

*(Note: Midterm 1.2 specifically asks about $X=\mathbb{R}^2$, and the exact same case argument holds on any product of ordered sets.)*

**Definition.** A preference relation $(\succeq,X)$ is **transitive** if for all $x,y,z\in X$, $x\succeq y$ and $y\succeq z$ imply $x\succeq z$.

**Proof.** Suppose $x\succeq y$ and $y\succeq z$ in $\mathbb{R}^2$. By definition of lexicographic preference, $x\succeq y\implies x_1\ge y_1$ and $y\succeq z\implies y_1\ge z_1$. Check the four exhaustive cases:

| Case | Conclusion |
| --- | --- |
| $x_1>y_1$ and $y_1>z_1$ | $x_1>z_1$, so $x\succ z$ (hence $x\succeq z$) |
| $x_1>y_1$ and $y_1=z_1$ | $x_1>z_1$, so $x\succ z$ (hence $x\succeq z$) |
| $x_1=y_1$ and $y_1>z_1$ | $x_1>z_1$, so $x\succ z$ (hence $x\succeq z$) |
| $x_1=y_1=z_1$ | Original comparisons require $x_2\ge y_2$ and $y_2\ge z_2$, so $x_2\ge z_2$ and hence $x\succeq z$ |

In all four cases $x\succeq z$, so the preference relation is transitive on $\mathbb{R}^2$ (and on $[0,1]^2$).

#### 1.3 Does a utility function exist on $X=[0,1]^2$?

**Answer: No.** Give both the Answer Key’s continuity check and the direct rational-number contradiction (writing both makes your exam answer bulletproof):

1. **Continuity violation (2026 Answer Key).** By Debreu’s representation theorem, any preference representable by a continuous utility function must be continuous (though discontinuous utilities can exist for some non-lexicographic relations, continuity failure flags the pathology). Let
   $$x^n=\left(\frac{1}{n},0\right),\qquad y=(0,1).$$
   Since $1/n>0$ for every integer $n\ge 1$, we have $x^n\succ y$ for all $n$. However, as $n\to\infty$, $x^n\to(0,0)$, whereas $y=(0,1)\succ(0,0)$ because $0=0$ and $1>0$. Thus the upper contour set $\{x\in X: x\succeq y\}$ is not closed, violating continuity.
2. **Direct nonexistence proof (PS1 Q3b — rules out even discontinuous utility functions).** Suppose for contradiction that some real-valued function $u:[0,1]^2\to\mathbb{R}$ represents $\succeq$. For every $t\in[0,1]$, $(t,1)\succ(t,0)$, so $u(t,1)>u(t,0)$, making the open interval
   $$I_t=\big(u(t,0),\,u(t,1)\big)$$
   nonempty. Whenever $t<t'$, $(t',0)\succ(t,1)$ because $t'>t$, which implies $u(t',0)>u(t,1)$. Hence $I_t\cap I_{t'}=\emptyset$: $\{I_t\}_{t\in[0,1]}$ is an uncountable collection of pairwise disjoint, nonempty open intervals in $\mathbb{R}$. Every nonempty open interval contains at least one rational number $q_t\in\mathbb{Q}$, and disjoint intervals must contain distinct rationals. This constructs an injection $t\mapsto q_t$ from the uncountable set $[0,1]$ into the countable set $\mathbb{Q}$, which is impossible. Therefore no utility function—continuous or discontinuous—represents lexicographic preferences on $[0,1]^2$.

For a proof question, state the definition being tested, write the exhaustive cases or explicit sequence/contradiction, and check the conclusion.

> **What to write**

**1.1** Completeness means that, for all $x,y\in X$, at least one of $x\succeq y$ and $y\succeq x$ holds. Compare $x_1$ and $y_1$. The larger first coordinate ranks higher. Under a tie, compare $x_2$ and $y_2$ in the same way. If both coordinates tie, the bundles are identical and thus indifferent. Every pair is comparable.

**1.2** Transitivity means that $x\succeq y$ and $y\succeq z$ imply $x\succeq z$. For these preferences, the two comparisons imply $x_1\ge y_1\ge z_1$. If either inequality is strict, $x_1>z_1$ and $x\succ z$. If both are equalities, then $x_2\ge y_2\ge z_2$ and $x\succeq z$. The same argument holds on $\mathbb R^2$.

**1.3** No real-valued utility represents this preference. If $u$ did, each $t\in[0,1]$ would give a nonempty interval $(u(t,0),u(t,1))$ since $(t,1)\succ(t,0)$. For $t<t'$, $(t',0)\succ(t,1)$, so the intervals are pairwise disjoint. Each contains a distinct rational, which would put uncountably many distinct rationals in $\mathbb Q$. This is impossible.

### Choosing a bundle with a budget

A consumer with prices $p=(p_1,p_2)\in\mathbb{R}^2_{++}$ and income $w>0$ chooses from bundles in $\mathbb{R}^2_+$ satisfying $p_1x_1+p_2x_2\leq w$. The **Marshallian demand** $D(p,w)$ is the set of utility-maximizing affordable bundles, and the **indirect utility** is $v(p,w)=\max_{p\cdot x\le w} u(x)$. A maximum is guaranteed when utility is continuous and the budget set is nonempty and compact ($p\gg 0$). When preferences are locally nonsatiated (or strictly increasing), leaving income unspent cannot be optimal, so $p\cdot x=w$ binds at the optimum.

### Worked examples: Problem Set 1 — consumer demand (Q4–Q5)

#### PS1 Q4: Cobb-Douglas utility $u(x_1,x_2)=x_1^{1/2}x_2^{1/2}$

> **Original question**

**4.** Consider the utility-maximization problem on $X=\mathbb R^2_+$ with Cobb–Douglas utility
$$u(x_1,x_2)=x_1^{1/2}x_2^{1/2},$$
where $p=(p_1,p_2)\in\mathbb R^2_{++}$ and $w>0$.

(a) Show that an optimal bundle is interior and exhausts the budget. Use the first-order conditions to derive the Marshallian demand $D(p,w)$ and the indirect utility function $v(p,w)$.

(b) Compute the demanded bundle and indirect utility when $(p_1,p_2,w)=(4,1,80)$.

(c) Verify Walras’ law and degree-zero homogeneity of demand at the values in part (b), using $\lambda=2$.

> **Walkthrough**

- **(a) Interiority, binding budget, Marshallian demand $D(p,w)$, and indirect utility $v(p,w)$.**
  1. *Interiority:* Any boundary bundle with $x_1=0$ or $x_2=0$ yields $u(x)=0$. By contrast, the affordable bundle $\big(\tfrac{w}{2p_1},\tfrac{w}{2p_2}\big)$ satisfies $p_1\tfrac{w}{2p_1}+p_2\tfrac{w}{2p_2}=w$ and gives $u=\frac{w}{2\sqrt{p_1p_2}}>0$. Thus any optimal bundle satisfies $x_1>0$ and $x_2>0$.
  2. *Binding budget:* For $x_1,x_2>0$, $u$ is strictly increasing in each good. If $p_1x_1+p_2x_2<w$, increasing $x_1$ by a small $\varepsilon>0$ remains affordable and strictly raises utility. Hence $p_1x_1+p_2x_2=w$ at the optimum.
  3. *First-order conditions:* Maximize $u$ directly (or take $\ln u=\frac12\ln x_1+\frac12\ln x_2$, a strictly increasing concave transformation that guarantees FOCs are sufficient). With Lagrangian $\mathcal L=x_1^{1/2}x_2^{1/2}+\lambda(w-p_1x_1-p_2x_2)$:
     $$\frac{1}{2}x_1^{-1/2}x_2^{1/2}=\lambda p_1,\qquad \frac{1}{2}x_1^{1/2}x_2^{-1/2}=\lambda p_2,\qquad p_1x_1+p_2x_2=w.$$
     (Equivalently, $\frac{1}{2x_1}=\lambda p_1$ and $\frac{1}{2x_2}=\lambda p_2$ from the log Lagrangian.) Dividing the first FOC by the second cancels $\frac12$ and $\lambda$:
     $$\frac{x_2}{x_1}=\frac{p_1}{p_2}\quad\Longrightarrow\quad p_2x_2=p_1x_1.$$
     Each good gets an equal share of expenditure. Substituting $p_2x_2=p_1x_1$ into $p_1x_1+p_2x_2=w$ gives $2p_1x_1=w$, hence
     $$D(p,w)=\left\{\left(\frac{w}{2p_1},\,\frac{w}{2p_2}\right)\right\},\qquad v(p,w)=\left(\frac{w}{2p_1}\right)^{1/2}\left(\frac{w}{2p_2}\right)^{1/2}=\frac{w}{2\sqrt{p_1p_2}}.$$
- **(b) Evaluate at $(p_1,p_2,w)=(4,1,80)$.**
  $$x_1^*=\frac{80}{2(4)}=10,\qquad x_2^*=\frac{80}{2(1)}=40,$$
  $$D(4,1,80)=\{(10,40)\},\qquad v(4,1,80)=\sqrt{10\cdot 40}=20.$$
- **(c) Verify Walras’ law and degree-zero homogeneity at $\lambda=2$.**
  - *Walras’ law:* Expenditure equals wealth: $p\cdot x^*=4(10)+1(40)=80=w$.
  - *Degree-zero homogeneity:* Multiplying prices and wealth by $\lambda=2$ gives $(2p_1,2p_2,2w)=(8,2,160)$:
    $$D(8,2,160)=\left\{\left(\frac{160}{2(8)},\,\frac{160}{2(2)}\right)\right\}=\{(10,40)\}=D(4,1,80).$$
    (Likewise $v(8,2,160)=\frac{160}{2\sqrt{8\cdot 2}}=20=v(4,1,80)$.)

> **What to write**

(a) A bundle with either good equal to zero has utility zero. A feasible bundle with both goods positive has positive utility, so the optimum is interior. Because utility strictly increases in either good at an interior bundle, an optimum spends all income: $p_1x_1+p_2x_2=w$.

Use $\mathcal L=\frac12\log x_1+\frac12\log x_2+\lambda(w-p_1x_1-p_2x_2)$. The first-order conditions are $\frac{1}{2x_1}=\lambda p_1$ and $\frac{1}{2x_2}=\lambda p_2$. Dividing gives $p_1x_1=p_2x_2$. Together with the budget, each good receives half of income:
$$D(p,w)=\left\{\left(\frac{w}{2p_1},\frac{w}{2p_2}\right)\right\},\qquad v(p,w)=\frac{w}{2\sqrt{p_1p_2}}.$$

(b) $x_1^*=80/[2(4)]=10$ and $x_2^*=80/[2(1)]=40$. Hence $D(4,1,80)=\{(10,40)\}$ and $v(4,1,80)=\sqrt{10\cdot40}=20$.

(c) Walras’ law holds because $4(10)+1(40)=80=w$. For $\lambda=2$, prices and income become $(8,2,160)$, and
$$D(8,2,160)=\left\{\left(\frac{160}{2(8)},\frac{160}{2(2)}\right)\right\}=\{(10,40)\}=D(4,1,80).$$
Demand is unchanged when prices and income are scaled together, so it is homogeneous of degree zero.

#### PS1 Q5: Perfect complements $u(x_1,x_2)=\min\{x_1,2x_2\}$

> **Original question**

**5.** Consider the utility-maximization problem on $X=\mathbb R^2_+$ with perfect-complements utility
$$u(x_1,x_2)=\min\{x_1,2x_2\},$$
where $p=(p_1,p_2)\in\mathbb R^2_{++}$ and $w\ge0$.

(a) Derive the Marshallian demand $D(p,w)$ and the indirect utility function $v(p,w)$. Give an economic explanation for the proportions in the optimal bundle.

(b) Compute the demanded bundle and indirect utility when $(p_1,p_2,w)=(3,2,80)$.

(c) Show that the preferences represented by $u$ are convex but not strictly convex. Explain why the demand correspondence is nevertheless a singleton (and hence convex-valued).

> **Walkthrough**

- **(a) Symbolic Marshallian demand $D(p,w)$, indirect utility $v(p,w)$, and economic intuition.**
  Let $t=\min\{x_1,2x_2\}$ be the utility level of an affordable bundle $(x_1,x_2)$. By definition of the minimum, $x_1\ge t$ and $x_2\ge t/2$. Since $p_1,p_2>0$, any affordable bundle achieving utility $t$ must cost at least
  $$w\ge p_1x_1+p_2x_2\ge p_1 t+p_2\frac{t}{2}=\frac{2p_1+p_2}{2}\,t\quad\Longrightarrow\quad t\le \frac{2w}{2p_1+p_2}.$$
  Attaining the upper bound requires equality in all three places: $x_1=t$, $x_2=t/2$ (meaning $x_1=2x_2$), and $p_1x_1+p_2x_2=w$. Setting $t^*=\frac{2w}{2p_1+p_2}$ uniquely pins down the optimal bundle:
  $$D(p,w)=\left\{\left(\frac{2w}{2p_1+p_2},\,\frac{w}{2p_1+p_2}\right)\right\},\qquad v(p,w)=\frac{2w}{2p_1+p_2}.$$
  *Economic explanation:* Good 1 and good 2 are useful only in the fixed ratio $x_1=2x_2$ (two units of good 1 per unit of good 2). Extra units of one good without the matching proportion of the other leave utility unchanged and waste income since prices are positive. The consumer effectively buys $(2,1)$ “kits,” each costing $2p_1+p_2$; income $w$ buys $\frac{w}{2p_1+p_2}$ kits, independent of relative prices except through total affordability.
- **(b) Evaluate at $(p_1,p_2,w)=(3,2,80)$.**
  Here $2p_1+p_2=2(3)+2=8$ (each $(2,1)$ kit costs $8$, so income buys $10$ kits):
  $$x_1^*=\frac{2(80)}{8}=20,\qquad x_2^*=\frac{80}{8}=10,$$
  $$D(3,2,80)=\{(20,10)\},\qquad v(3,2,80)=\min\{20,2(10)\}=20.$$
  Check spending: $3(20)+2(10)=80$.
- **(c) Convexity vs. strict convexity, and why demand is still a singleton.**
  - *Convex:* For any $t\ge 0$, the upper contour set is
    $$U(t)=\{x\in\mathbb{R}^2_+ : \min\{x_1,2x_2\}\ge t\}=\{x\in\mathbb{R}^2_+ : x_1\ge t\}\cap\{x\in\mathbb{R}^2_+ : x_2\ge t/2\},$$
    which is the intersection of two closed half-spaces (and $\mathbb{R}^2_+$), and any intersection of convex sets is convex. Hence the preference relation is convex.
  - *Not strictly convex:* Pick two distinct indifferent bundles on the vertical flat portion of the $t=1$ indifference curve, such as $x=(1,1)$ and $y=(1,2)$. Then $x\neq y$ and $u(x)=\min\{1,2\}=1=\min\{1,4\}=u(y)$, so $x\sim y$. Their midpoint is $z=\frac12 x+\frac12 y=(1,3/2)$, which has $u(z)=\min\{1,3\}=1$, so $z\sim x$ rather than $z\succ x$. Strict convexity fails because L-shaped indifference curves have flat horizontal and vertical segments.
  - *Why demand is still a singleton:* Strict convexity is sufficient for single-valued demand, not necessary. Any point on a flat segment ($x_1\neq 2x_2$) wastes money on excess units of one good; at $p\gg 0$, shifting to the kink $(t,t/2)$ strictly lowers cost and frees income to move to a strictly higher indifference curve (for $w>0$). Thus only bundles on the kink ray $x_1=2x_2$ can be optimal, and the downward-sloping budget line $p_1x_1+p_2x_2=w$ meets that ray at a single point. A singleton is trivially a convex set, consistent with convex preferences producing convex-valued demand.

**Corner example (perfect substitutes).** With $u(x_1,x_2)=2x_1+x_2$, prices $(3,1)$, and income $12$, good 1 gives $2/3$ utility per dollar and good 2 gives $1$. Put every dollar into good 2, so $(x_1,x_2)=(0,12)$ and utility is $12$. The other corner, $(4,0)$, gives utility $8$. The marginal utilities per dollar stay constant here, so moving money from good 1 to good 2 always helps. Setting marginal utilities per dollar equal applies only at an interior optimum.

> **What to write**

(a) To attain utility $t$, a consumer needs $x_1\ge t$ and $x_2\ge t/2$. At positive prices the least-cost bundle for this utility level is $(t,t/2)$, which costs $t(p_1+p_2/2)$. Thus the largest affordable utility is $t^*=2w/(2p_1+p_2)$. The unique bundle attaining it is
$$D(p,w)=\left\{\left(\frac{2w}{2p_1+p_2},\frac{w}{2p_1+p_2}\right)\right\},\qquad v(p,w)=\frac{2w}{2p_1+p_2}.$$
The buyer chooses the fixed proportion $x_1=2x_2$. Extra units of only one good do not raise the minimum in the utility function and waste money.

(b) Since $2p_1+p_2=8$, $x_1^*=160/8=20$ and $x_2^*=80/8=10$. Therefore $D(3,2,80)=\{(20,10)\}$ and $v(3,2,80)=\min\{20,2(10)\}=20$. The bundle exhausts the budget: $3(20)+2(10)=80$.

(c) For every $t\ge0$, the upper contour set is
$$U(t)=\{x_1\ge t\}\cap\{x_2\ge t/2\},$$
an intersection of half-spaces, so it is convex. Hence preferences are convex.

They are not strictly convex. For example $x=(1,1)$ and $y=(1,2)$ are distinct but both give utility 1. Their midpoint $(1,3/2)$ also gives utility 1, so the midpoint is not strictly preferred.

Demand is still a singleton. With positive prices, a bundle with excess units beyond the ratio $x_1=2x_2$ wastes expenditure. The optimum must therefore lie at the kink, where the ratio and binding budget determine one unique bundle. Strict convexity is sufficient for unique demand, but not necessary.

### Demand checks

Always verify three things after solving a demand problem: (1) **Walras’ law** ($p\cdot x^*=w$ under local nonsatiation), (2) **degree-zero homogeneity** ($D(\lambda p,\lambda w)=D(p,w)$), and (3) **category check**—never confuse a chosen bundle $(x_1^*,x_2^*)$ with its utility number $v(p,w)$, or convex preferences (preferring mixtures) with a convex utility function.

> **Try it.** For $u=\sqrt{x_1x_2}$, prices $(2,2)$ and income $40$, find demand and utility.
>
> **Answer.** Each good gets half the budget, so $x_1=10$, $x_2=10$. The utility is $\sqrt{100}=10$, and spending is $40$.

## 2. Choice under risk

> When outcomes are uncertain, how do we compare a lottery with a sure payment?

**Course references.** Notes 2.4–2.5.

### Describe the lottery before evaluating it

A **lottery** assigns probabilities to possible outcomes. Write $L=(p_1,\ldots,p_n)$, where $p_k$ is the probability of outcome $k$, each $p_k\geq 0$, and probabilities sum to one. A **von Neumann-Morgenstern utility** $u(k)$ scores each outcome. Under expected utility, the lottery’s value is the probability-weighted average
$$U(L)=\sum_k p_k u(k).$$
Convert each money outcome into utility before averaging. With linear utility, expected dollars give the same ranking.

### Worked example: compare a lottery and a sure amount

Suppose utility of wealth is $u(w)=\sqrt{w}$. You start with wealth of 100 dollars. A fair coin flip either adds 44 dollars or subtracts 36 dollars. The final wealth amounts are 144 and 64.

1. List final outcomes: $100+44=144$ and $100-36=64$.
2. Convert outcomes to utility and place all three inputs in a table.

   | Final wealth | Probability | Utility |
   | ---: | ---: | ---: |
   | 144 | $1/2$ | $\sqrt{144}=12$ |
   | 64 | $1/2$ | $\sqrt{64}=8$ |
3. Weight by probabilities: $EU=\frac12(12)+\frac12(8)=10$.
4. Compare with a sure amount by finding the wealth that gives utility 10. Solve $\sqrt{CE}=10$, so the **certainty equivalent** is $CE=100$.
5. The expected final wealth is $\frac12(144)+\frac12(64)=104$. The **risk premium** is expected wealth minus certainty equivalent, $104-100=4$. It is the amount the person would give up to avoid this risk.

The lottery has positive expected dollar gain of $4$, yet its certainty equivalent is the starting wealth of $100$. The concave square-root utility captures risk aversion. Keep expected utility, expected wealth, certainty equivalent, and risk premium distinct. They answer different questions.

### Why expected utility needs independence

Expected utility theory represents preferences over lotteries with a utility function over outcomes, provided standard conditions including completeness, transitivity, continuity, and the **independence axiom** hold. Independence says that if you prefer lottery $L$ to $L'$, mixing both with the same third lottery $L''$ in the same proportions does not reverse the ranking. In symbols, $L\succeq L'$ implies $\alpha L+(1-\alpha)L''\succeq\alpha L'+(1-\alpha)L''$ for $0<\alpha\leq 1$.

Intuition: the shared part of the two options should not determine which one is better. If the ranking reverses just because an identical background lottery is added to both, independence fails. An expected-utility representation has a special property: the utility of a mixture is the same weighted average of the utilities of its component lotteries.

### A reusable calculation template

For any risk problem, make a table with outcome, probability, and utility. Multiply each utility by its probability and add. To find the certainty equivalent, set utility of a sure wealth equal to the expected utility and solve for wealth. For a risk premium, subtract certainty equivalent from expected wealth. Check that probabilities sum to one and that the certainty equivalent has the right units, dollars rather than utility.

> **Try it.** With $u(w)=\sqrt{w}$, a lottery gives final wealth $100$ or $36$ with equal probability. Find expected utility and its certainty equivalent.
>
> **Answer.** $EU=\frac12(10)+\frac12(6)=8$. Thus $\sqrt{CE}=8$ and $CE=64$.

## 3. Normal form, timing, and solution concepts

> How do we represent strategic choices, and what makes a strategy profile an equilibrium?

**Course references.** Notes 3.1–3.13, Problem Set 2 (Q1–Q5), 2026 Midterm Question 2 (2.1–2.5).

### Actions and strategies depend on what a player knows

A **normal-form game** is $G=(N,\{S_i\}_{i\in N},\{u_i\}_{i\in N})$: the set of players $N$, each player’s strategy set $S_i$, and each player’s payoff function $u_i:\prod_j S_j\to\mathbb{R}$. Payoff pairs $(u_1,u_2)$ list Player 1 (row player) first and Player 2 (column player) second unless stated otherwise.

In a simultaneous game, each player has one information set, so strategies are just actions. In a sequential game where Player 2 observes Player 1’s move, Player 2 has one information set per move of Player 1, and a **strategy** must specify an action at **every** information set—even unreached ones. Counting rule: if player $i$ has $K$ information sets with $m_1,\ldots,m_K$ actions, then $|S_i|=m_1\cdots m_K$.

### Dominance, Nash equilibrium, and rationalizability

- **Strict dominance:** $s_i$ is **strictly dominated** by $s_i'$ if $u_i(s_i',s_{-i})>u_i(s_i,s_{-i})$ for every $s_{-i}\in S_{-i}$. Repeated deletion of strictly dominated strategies (**IDSDS**) eliminates strictly dominated strategies round by round; the order of deletion does not affect the surviving set. Payoff ties against even one opposing strategy rule out strict dominance (that is only **weak dominance**, where $u_i(s_i',s_{-i})\ge u_i(s_i,s_{-i})$ with at least one strict inequality).
- **Rationalizable strategies:** Strategies that survive iterated deletion of strategies strictly dominated by pure or mixed strategies. Every Nash equilibrium (pure or mixed) survives IDSDS, though surviving strategies need not form a Nash equilibrium. If IDSDS leaves a single profile, that profile is the unique equilibrium (pure and mixed).
- **Nash equilibrium (NE):** A strategy profile $s^*$ where $s_i^*\in BR_i(s_{-i}^*)=\arg\max_{s_i\in S_i} u_i(s_i,s_{-i}^*)$ for every $i$. In a two-player matrix, underline (or **bold**) the maximum first payoff down each column for Player 1 and the maximum second payoff across each row for Player 2; cells with both numbers marked are pure NE.
- **Mixed NE:** Each player’s randomization must keep the **opponent** indifferent across all actions the opponent plays with positive probability.
- **Subgame perfect Nash equilibrium (SPNE):** A strategy profile that induces a Nash equilibrium in **every subgame** (starting at any singleton information set and keeping all successors intact). In finite games of perfect information, **backward induction** finds SPNE and eliminates Nash equilibria sustained by **incredible threats** (off-path actions a player would not actually carry out if that node were reached).

### Worked example: 2026 Midterm Question 2 (sequential and simultaneous)

> **Original question**

**2 Game Theory, Timing and Strategies**

Take a simple two player game with each player having two actions. Player 1’s set of actions is $\{a_1,b_1\}$. Player 2’s set of actions is $\{c_2,d_2\}$. The players’ payoffs over the four possible action combinations are as follows:

$$
\begin{aligned}
u_1(a_1,c_2)&=0  & u_2(a_1,c_2)&=5\\
u_1(a_1,d_2)&=20 & u_2(a_1,d_2)&=0\\
u_1(b_1,c_2)&=4  & u_2(b_1,c_2)&=0\\
u_1(b_1,d_2)&=0  & u_2(b_1,d_2)&=10
\end{aligned}
$$

**2.1 Part 1: sequential timing**

Suppose this is a sequential choice game in which player 1 goes first, then player 2 observes player 1’s choice and makes her choice.

**2.1** Write the Normal Form of the game and construct the Game matrix.

**2.2** Find the set of strategies the remain after iterated deletion of strictly dominated strategies, and find the set of Nash Equilibrium.

**2.3** Define Pareto efficiency. Evaluate all NE outcomes for Pareto efficiency.

**2.2 Part 2: simultaneous timing:**

Suppose this is a simultaneous choice game.

**2.4** Write the Normal Form of the game and construct the Game matrix.

**2.5** Find the set of strategies the remain after iterated deletion of strictly dominated strategies, and find the set of *all* Nash Equilibrium (including mixed strategies).

> **Walkthrough**

#### Part 1 (2.1–2.3): Sequential timing (Player 1 moves first, Player 2 observes)

- **2.1 Normal form and game matrix.** Players $N=\{1,2\}$. Player 1 has $S_1=\{a_1,b_1\}$. Player 2 observes Player 1’s move (two information sets, two actions each), so she has $2\times 2=4$ contingent plans $xy$ (“$x$ after $a_1$, $y$ after $b_1$”):
  $$S_2=\{c_2c_2,\ c_2d_2,\ d_2c_2,\ d_2d_2\}.$$
  Payoffs follow $u_i(a_1,xy)=u_i(a_1,x)$ and $u_i(b_1,xy)=u_i(b_1,y)$ (bold marks best responses):

  | Player 1 / Player 2 | $c_2c_2$ | $c_2d_2$ | $d_2c_2$ | $d_2d_2$ |
  | --- | --- | --- | --- | --- |
  | $a_1$ | (0, **5**) | (**0**, **5**) | (**20**, 0) | (**20**, 0) |
  | $b_1$ | (**4**, 0) | (**0**, **10**) | (4, 0) | (0, **10**) |

![Midterm Q2 (Part 1) sequential game tree showing Player 2’s unique optimal choices $c_2$ after $a_1$ and $d_2$ after $b_1$.](Figures/Midterm_Q2_Tree.png)

- **2.2 IDSDS and Nash equilibria.**
  1. *IDSDS:* Compare Player 2’s four plans against $(a_1,b_1)$: $c_2d_2$ pays $(5,10)$, whereas $d_2c_2$ pays $(0,0)$, so **$d_2c_2$ is strictly dominated by $c_2d_2$ and deleted**. Neither $c_2c_2$ $(5,0)$ nor $d_2d_2$ $(0,10)$ is *strictly* dominated by $c_2d_2$ (they tie on one row: $5=5$ after $a_1$, $10=10$ after $b_1$, so they are only weakly dominated). Once $d_2c_2$ is removed, $a_1$ pays $(0,0,20)$ and $b_1$ pays $(4,0,0)$ against $\{c_2c_2,c_2d_2,d_2d_2\}$, so neither Player 1 action dominates the other. **Surviving IDSDS set:** $S_1=\{a_1,b_1\}$ and $S_2=\{c_2c_2,c_2d_2,d_2d_2\}$.
  2. *Nash equilibria (and SPNE):* Marking best responses in the matrix shows **two pure-strategy Nash equilibria**, both with Player 2 playing $c_2d_2$:
     $$(a_1,\ c_2d_2)\ \text{yielding }(0,5),\qquad (b_1,\ c_2d_2)\ \text{yielding }(0,10),$$
     as well as all mixed equilibria $(\sigma_1, c_2d_2)$ where Player 1 mixes arbitrarily between $a_1$ and $b_1$ (since $0=0$) and Player 2 plays $c_2d_2$. *(Exam note: the official typed Answer Key notes that the handwritten key highlighted $(b_1,c_2d_2)$ with payoffs $(0,10)$ and marked $d_2c_2$ eliminated; listing both pure NE and the tie explains why $(b_1,c_2d_2)$ is one of two NE—and both $(a_1,c_2d_2)$ and $(b_1,c_2d_2)$ are also SPNE since $c_2d_2$ is Player 2’s unique best move in both subgames: $5>0$ after $a_1$, $10>0$ after $b_1$.)*
- **2.3 Pareto efficiency definition and evaluation of all NE outcomes.**
  An outcome is **Pareto efficient (Pareto optimal)** if there is no feasible outcome that makes at least one player strictly better off without making any other player strictly worse off.
  - **$(b_1,c_2d_2)\to(0,10)$ is Pareto optimal:** $10$ is Player 2’s maximum payoff in the game, and every other outcome giving Player 1 strictly more than $0$—namely $(20,0)$ and $(4,0)$—makes Player 2 strictly worse off ($0<10$).
  - **$(a_1,c_2d_2)\to(0,5)$ is NOT Pareto optimal:** It is Pareto dominated by $(b_1,c_2d_2)\to(0,10)$, which keeps Player 1 at $0$ while making Player 2 strictly better off ($10>5$). Likewise, any mixed equilibrium putting positive probability $p>0$ on $a_1$ yields $(0, 5p+10(1-p))$, which has $5p+10(1-p)<10$ and is Pareto dominated by $(0,10)$.

#### Part 2 (2.4–2.5): Simultaneous timing

- **2.4 Normal form and game matrix.** Players $N=\{1,2\}$; neither sees the other’s move, so $S_1=\{a_1,b_1\}$ and $S_2=\{c_2,d_2\}$:

  | Player 1 / Player 2 | $c_2$ | $d_2$ |
  | --- | --- | --- |
  | $a_1$ | (0, **5**) | (**20**, 0) |
  | $b_1$ | (**4**, 0) | (0, **10**) |

- **2.5 IDSDS and all Nash equilibria.**
  1. *IDSDS:* No strategy is strictly dominated (for Player 1, $a_1=(0,20)$ vs $b_1=(4,0)$; for Player 2, $c_2=(5,0)$ vs $d_2=(0,10)$). Both strategy sets survive intact: $S_1=\{a_1,b_1\}$, $S_2=\{c_2,d_2\}$.
  2. *Pure NE:* None (no cell has both payoffs bolded).
  3. *Mixed NE:* Let $\mu_1=\Pr(a_1)$ and $\mu_2=\Pr(c_2)$. Indifference for Player 2 requires $\mu_1$ to equate Player 2’s expected payoffs from $c_2$ and $d_2$; indifference for Player 1 requires $\mu_2$ to equate Player 1’s expected payoffs from $a_1$ and $b_1$:
     $$5\mu_1+0(1-\mu_1)=0\mu_1+10(1-\mu_1)\implies 15\mu_1=10\implies \mu_1^*=\frac{10}{15}=\frac{2}{3},$$
     $$0\mu_2+20(1-\mu_2)=4\mu_2+0(1-\mu_2)\implies 24\mu_2=20\implies \mu_2^*=\frac{20}{24}=\frac{5}{6}.$$
     The unique mixed NE is $\big(\mu_1^*=\tfrac23,\ \mu_2^*=\tfrac56\big)$, with expected payoffs $u_1=4(\tfrac56)=\tfrac{10}{3}$ and $u_2=5(\tfrac23)=\tfrac{10}{3}$.

*(Trap check: Player 1’s mixing probability $\mu_1$ is pinned down by **Player 2’s** payoffs, and Player 2’s mixing probability $\mu_2$ is pinned down by **Player 1’s** payoffs.)*

> **What to write**

**2.1** The players are $N=\{1,2\}$. The strategy sets are $S_1=\{a_1,b_1\}$ and $S_2=\{c_2c_2,c_2d_2,d_2c_2,d_2d_2\}$. The first letter is the response to $a_1$ and the second the response to $b_1$. Payoffs are ordered $(u_1,u_2)$.

| | $c_2c_2$ | $c_2d_2$ | $d_2c_2$ | $d_2d_2$ |
| --- | --- | --- | --- | --- |
| $a_1$ | (0, 5) | (0, 5) | (20, 0) | (20, 0) |
| $b_1$ | (4, 0) | (0, 10) | (4, 0) | (0, 10) |

**2.2** $c_2d_2$ strictly dominates $d_2c_2$ for Player 2 because $(5,10)$ beats $(0,0)$ in both rows. The surviving sets are $\{a_1,b_1\}$ and $\{c_2c_2,c_2d_2,d_2d_2\}$. All Nash equilibria have Player 2 playing $c_2d_2$ and Player 1 choosing $a_1$ with any probability $x\in[0,1]$. In particular both pure first moves are equilibria because each gives Player 1 zero against $c_2d_2$.

**2.3** An outcome is Pareto efficient if no feasible outcome makes someone strictly better off while leaving everyone else at least as well off. The equilibrium at $x=0$ yields $(0,10)$, which is efficient because 10 is attainable for Player 2 only with Player 1 receiving zero. Every $x>0$ gives $(0,10-5x)$, which $(0,10)$ Pareto dominates.

**2.4** The players are $N=\{1,2\}$ and strategies are $S_1=\{a_1,b_1\}$ and $S_2=\{c_2,d_2\}$.

| | $c_2$ | $d_2$ |
| --- | --- | --- |
| $a_1$ | (0, **5**) | (**20**, 0) |
| $b_1$ | (**4**, 0) | (0, **10**) |

**2.5** Both strategy sets survive IDSDS and no cell has two best responses, so there is no pure NE. The unique mixed NE has $x=\Pr(a_1)=2/3$ and $y=\Pr(c_2)=5/6$, from $5x=10(1-x)$ and $20(1-y)=4y$, respectively.

### Worked examples: Problem Set 2 — all five problems

#### PS2 Q1: Iterated deletion and Nash equilibrium (Greg vs. Phil)

> **Original question**

**1 Iterated deletion**

The problem is based on the game matrix below.

| Greg / Phil | $n_P$ | $l_P$ | $h_P$ |
| --- | --- | --- | --- |
| $n_G$ | $(0,0)$ | $(1,2)$ | $(1,2)$ |
| $l_G$ | $(3,1)$ | $(3,3)$ | $(3,4)$ |
| $h_G$ | $(2,1)$ | $(4,3)$ | $(5,5)$ |

**1.A).** Find the solution set of strategies based on iterated deletion of strictly dominated strategies.

**1.B).** Find the set of Nash equilibrium.

> **Walkthrough**

| Greg / Phil | $n_P$ | $l_P$ | $h_P$ |
| --- | --- | --- | --- |
| $n_G$ | (0, 0) | (1, **2**) | (1, **2**) |
| $l_G$ | (**3**, 1) | (3, 3) | (3, **4**) |
| $h_G$ | (2, 1) | (**4**, 3) | (**5**, **5**) |

- **1.A IDSDS:**
  - *Round 1:* For Greg (read across rows), $l_G=(3,3,3)$ strictly dominates $n_G=(0,1,1)$ since $3>0, 3>1, 3>1$ (so does $h_G=(2,4,5)$). Neither $l_G$ nor $h_G$ dominates the other ($3>2$ vs $3<4$). For Phil (read down columns), $l_P=(2,3,3)$ strictly dominates $n_P=(0,1,1)$ since $2>0, 3>1, 3>1$. **Watch out:** $h_P=(2,4,5)$ only *weakly* dominates $l_P=(2,3,3)$ in Round 1 because they tie at $2=2$ against $n_G$, so we **cannot** delete $l_P$ yet. Delete $n_G$ and $n_P$.
  - *Round 2 (reduced $2\times 2$ on $\{l_G,h_G\}\times\{l_P,h_P\}$):* Now $n_G$ is gone, so $h_G=(4,5)$ strictly dominates $l_G=(3,3)$ and $h_P=(4,5)$ strictly dominates $l_P=(3,3)$. Delete $l_G$ and $l_P$.
  - *Solution set:* $\{(h_G, h_P)\}$, yielding payoffs $(5,5)$.
- **1.B Nash equilibria:** Best-response bolding in the original $3\times 3$ matrix identifies $(h_G,h_P)$ as the unique cell where both players best respond. Because IDSDS leaves a single strategy profile and no strictly dominated strategy can receive positive weight in any NE, $\{(h_G,h_P)\}$ is the unique Nash equilibrium in pure or mixed strategies.

> **What to write**

**1.A) Iterated deletion of strictly dominated strategies**

In round 1, Greg's $n_G$ is strictly dominated by $l_G$. Phil's $n_P$ is strictly dominated by $l_P$. Delete both.

In the reduced game on rows $l_G,h_G$ and columns $l_P,h_P$, Greg's $l_G$ is strictly dominated by $h_G$. Phil's $l_P$ is strictly dominated by $h_P$. Delete both.

The surviving strategy profile is $(h_G,h_P)$, with payoffs $(5,5)$.

**1.B) Nash equilibrium**

| Greg / Phil | $n_P$ | $l_P$ | $h_P$ |
| --- | --- | --- | --- |
| $n_G$ | $(0,0)$ | $(1,\mathbf{2})$ | $(1,\mathbf{2})$ |
| $l_G$ | $(\mathbf{3},1)$ | $(3,3)$ | $(3,\mathbf{4})$ |
| $h_G$ | $(2,1)$ | $(\mathbf{4},3)$ | $(\mathbf{5},\mathbf{5})$ |

Only $(h_G,h_P)$ is a mutual best response. It is the unique pure equilibrium. Because iterative deletion of strictly dominated strategies leaves only this profile, it is also the unique Nash equilibrium allowing mixed strategies.

#### PS2 Q2: Putting games into the normal form

> **Original question**

**2 Putting games into the Normal Form**

Consider the following 2 stage game $t=1,2,3$. The game has 2 players. In stage 1 player 1 takes one of two $\{a_1,b_1\}$. In stage 2 player two first observes that action of player 1 in stage 1 and then takes one of three actions $\{c_2,d_2,e_2\}$. The payoff of each player is as follows.

$$
\begin{array}{c|cc}
 & u_1 & u_2 \\\hline
(a_1,c_2)&10&8\\
(a_1,d_2)&8&9\\
(a_1,e_2)&12&-11\\
(b_1,c_2)&13&0\\
(b_1,d_2)&1&10\\
(b_1,e_2)&10&6
\end{array}
$$

1. Draw the game tree of the game.

2. Write out the set of strategies for each player.

3. Draw the normal form matrix for the game.

4. Find all Nash equilibrium.

5. Are there equilibrium that are based on incredible threats? Explain

> **Walkthrough**

Player 1 chooses from $\{a_1,b_1\}$; Player 2 observes the choice and chooses from $\{c_2,d_2,e_2\}$, with payoffs:
$$u(a_1,c_2)=(10,8),\quad u(a_1,d_2)=(8,9),\quad u(a_1,e_2)=(12,-11),$$
$$u(b_1,c_2)=(13,0),\quad u(b_1,d_2)=(1,10),\quad u(b_1,e_2)=(10,6).$$

- **1. Game tree:** Shown in the left panel of the PS2 trees figure below (solid teal branches mark Player 2’s backward-induction choices).
- **2. Strategy sets:** $S_1=\{a_1,b_1\}$. Player 2 has 2 information sets with 3 actions each, giving $|S_2|=3^2=9$ complete plans $xy$ (“$x_2$ after $a_1$, $y_2$ after $b_1$”; below abbreviated $cc,cd,\ldots,ee$):
  $$S_2=\{c_2c_2,\ c_2d_2,\ c_2e_2,\ d_2c_2,\ d_2d_2,\ d_2e_2,\ e_2c_2,\ e_2d_2,\ e_2e_2\}.$$
- **3. Normal form matrix:** Using $u_i(a_1,xy)=u_i(a_1,x)$ and $u_i(b_1,xy)=u_i(b_1,y)$ (abbreviating column names $c_2c_2\to cc$, etc.; bold marks best responses):

  | P1/P2 | $cc$ | $cd$ | $ce$ | $dc$ | $dd$ | $de$ | $ec$ | $ed$ | $ee$ |
  | ------ | ----- | ----- | ----- | ----- | ----- | ----- | -------- | -------- | -------- |
  | $a_1$ | (10,8) | (**10**,8) | (**10**,8) | (8,**9**) | (**8**,**9**) | (8,**9**) | (12,$-11$) | (**12**,$-11$) | (**12**,$-11$) |
  | $b_1$ | (**13**,0) | (1,**10**) | (**10**,6) | (**13**,0) | (1,**10**) | (**10**,6) | (**13**,0) | (1,**10**) | (10,6) |

- **4. All Nash equilibria:**
  - *Pure NE:* Only $(a_1, d_2d_2)$ has both payoffs bolded, giving outcome $(a_1,d_2)$ and payoffs $(8,9)$. Check by case analysis: if Player 1 plays $a_1$, Player 2 must pick $d_2$ after $a_1$ ($9>8>-11$); among $\{d_2c_2,d_2d_2,d_2e_2\}$, $a_1$ earns $8$ vs $b_1$ earning $(13,1,10)$, so only $d_2d_2$ keeps $a_1$ optimal. If Player 1 plays $b_1$, Player 2 must pick $d_2$ after $b_1$ ($10>6>0$), giving Player 1 only $1$ vs $(10,8,12)$ from $a_1$, so no NE uses $b_1$.
  - *Mixed NE:* Player 1 cannot mix: for any $\Pr(a_1)\in(0,1)$, Player 2’s expected payoff separates by contingency, uniquely forcing $d_2d_2$, against which $a_1$ strictly beats $b_1$ ($8>1$). When Player 1 plays $a_1$, Player 2 plays $d_2$ after $a_1$ and may mix off-path after $b_1$ with $(q_c,q_d,q_e)$ so long as $13q_c+q_d+10q_e\le 8$ (equivalently $12q_c+9q_e\le 7$). All yield outcome $(a_1,d_2)$ and payoffs $(8,9)$.
- **5. Incredible threats?** **No.** Backward induction gives $d_2$ after $a_1$ ($9>8>-11$) and $d_2$ after $b_1$ ($10>6>0$), so Player 1 chooses $a_1$ ($8>1$). Thus $\text{SPNE}=(a_1,d_2d_2)$, matching the unique pure NE: the action $d_2$ that deters $b_1$ is genuinely optimal for Player 2 if $b_1$ is ever reached, so it is a credible threat. *(Even in the off-path mixed NE, placing weight on $c_2$ or $e_2$ pays Player 1 $13$ or $10>8$, acting as promises rather than deterring threats. Note: an older department AK PDF contained a transposed table and residual `b ec` answer from an earlier payoff version; for the assigned payoffs above, $(a_1,d_2d_2)$ is unambiguously the unique pure NE and SPNE.)*

![PS2 Q2 and Q5 sequential game trees, with solid teal branches marking backward-induction choices.](Figures/PS2_Trees.png)

> **What to write**

**1. Game tree.** Player 1 moves first. After each of $a_1$ and $b_1$, Player 2 observes the move and chooses $c_2,d_2,$ or $e_2$. Player 2 has a separate decision node after each first move.

- After $a_1$, the terminal payoffs are $(10,8)$, $(8,9)$, and $(12,-11)$ after $c_2,d_2,e_2$.
- After $b_1$, they are $(13,0)$, $(1,10)$, and $(10,6)$.

**2. Strategy sets**

Player 1's strategy set is $S_1=\{a_1,b_1\}$. Player 2 must specify an action after each possible first move, so $S_2=\{cc,cd,ce,dc,dd,de,ec,ed,ee\}$. The first letter is the response after $a_1$, the second after $b_1$.

**3. Normal form matrix**

$$
\begin{array}{c|ccccccccc}
 & cc & cd & ce & dc & dd & de & ec & ed & ee\\ \hline
a_1 & (10,8)&(10,8)&(10,8)&(8,9)&(8,9)&(8,9)&(12,-11)&(12,-11)&(12,-11)\\
b_1 & (13,0)&(1,10)&(10,6)&(13,0)&(1,10)&(10,6)&(13,0)&(1,10)&(10,6)
\end{array}
$$

**4. All Nash equilibria**

The unique pure Nash equilibrium is $(a_1,dd)$, with realized outcome $(a_1,d_2)$ and payoffs $(8,9)$.

For mixed strategies, Player 1 plays $a_1$ for sure. Player 2 plays $d_2$ after $a_1$. After $b_1$, any mixture $(q_c,q_d,q_e)$ over $c_2,d_2,e_2$ is allowed if
$$q_c+q_d+q_e=1,\quad q_c,q_d,q_e\ge0,\quad 13q_c+q_d+10q_e\le8,$$
or equivalently $12q_c+9q_e\le7$. This keeps Player 1 from preferring $b_1$. Thus there is a continuum of mixed-strategy Nash equilibria that differ only in Player 2's off-path action after $b_1$.

**5. Incredible threats**

The unique subgame-perfect equilibrium is $(a_1,dd)$. Backward induction gives $d_2$ after $a_1$ because $9>8>-11$, and $d_2$ after $b_1$ because $10>6>0$. Player 1 then chooses $a_1$, since $8>1$.

The response $d_2$ after $b_1$ is credible because Player 2 really would prefer it if that subgame were reached. No equilibrium needs an incredible threat. In mixed Nash equilibria, some off-path plans may prescribe actions other than $d_2$ after $b_1$. Those plans are not subgame perfect because they fail Player 2's best-response test in that subgame.

#### PS2 Q3: Timing and strategies (Matching Pennies, Parts 2.1–2.3)

> **Original question**

**3 Timing and Strategies**

Take a simple two player game with each player having actions 0 or 1. Player 1 gets \$1 if the actions match and \$0 if they do not match. Player 2 gets \$0 if the actions match and \$1 if they do not match.

**2.1** Suppose the game is simultaneous choice game. Explain the strategies of each player.

**2.2** Suppose the game is sequential choice game in which player 1 goes first, then player 2 observes player 1’s choice and makes her choice. Explain the strategies of each player.

**2.3** Explain the difference in the normal form of these two games.

> **Walkthrough**

Each player has actions $\{0,1\}$; Player 1 wins $\$1$ if actions match (else $\$0$), while Player 2 wins $\$1$ if they do not match (else $\$0$).

- **2.1 Simultaneous choice:** Neither player sees the other’s move, so each has one information set and $S_1=S_2=\{0,1\}$:

  | P1 / P2 | $0$ | $1$ |
  | --- | --- | --- |
  | $0$ | (**1**, 0) | (0, **1**) |
  | $1$ | (0, **1**) | (**1**, 0) |

  No pure NE exists. Letting $p=\Pr(\text{P1 plays }1)$ and $q=\Pr(\text{P2 plays }1)$, Player 1 is indifferent when $1-q=q\implies q=1/2$, and Player 2 is indifferent when $p=1-p\implies p=1/2$. Each mixes $50/50$ and earns $\$1/2$.
- **2.2 Sequential choice (Player 1 moves first, Player 2 observes):** Player 1 still has $S_1=\{0,1\}$. Player 2 has two information sets (after $0$ and after $1$), so she has $2\times 2=4$ complete contingent plans $(x,y)$ (“play $x$ after $0$, $y$ after $1$”):
  $$S_2=\{(0,0)\text{ always 0},\quad (0,1)\text{ copy},\quad (1,0)\text{ do the opposite},\quad (1,1)\text{ always 1}\}.$$
- **2.3 How the normal forms differ:** The simultaneous game is $2\times 2$, whereas the sequential game is $2\times 4$:

  | P1 / P2 | $(0,0)$ | $(0,1)$ | $(1,0)$ | $(1,1)$ |
  | --- | --- | --- | --- | --- |
  | $0$ | (**1**, 0) | (**1**, 0) | (**0**, **1**) | (0, **1**) |
  | $1$ | (0, **1**) | (**1**, 0) | (**0**, **1**) | (**1**, 0) |

  **Key takeaways:** (1) Timing and information enter the normal form **solely through the strategy sets** ($S_2$ expands when P2 observes P1; columns $(0,0)$ and $(1,1)$ repeat the simultaneous matrix while $(0,1)$ and $(1,0)$ condition on P1’s move). (2) Predictions flip: $(1,0)$ (“do the opposite”) guarantees P2 $\$1$ against both moves, giving pure NE $(0,(1,0))$ and $(1,(1,0))$ (and any P1 mixture against $(1,0)$) with payoffs $(0,1)$, compared to $(1/2,1/2)$ simultaneously. (3) The $2\times 4$ normal form could equally represent a simultaneous game where P2 submits a contingent plan to a referee beforehand, so the normal form abstracts away from explicit timing beyond what strategies condition on.

> **What to write**

**2.1 Simultaneous timing**

Neither player observes the other's action before choosing, so $S_1=S_2=\{0,1\}$.

**2.2 Sequential timing**

Player 1 still has $S_1=\{0,1\}$. Player 2 observes Player 1's action, so Player 2 must specify a response after both possible actions:
$$S_2=\{(0,0),(0,1),(1,0),(1,1)\},$$
where the first entry is the response after Player 1 chooses 0 and the second is the response after Player 1 chooses 1.

**2.3 Difference in the normal forms**

The simultaneous normal form is $2\times2$. The sequential normal form is $2\times4$ because Player 2 has four contingent plans.

| P1/P2 | $(0,0)$ | $(0,1)$ | $(1,0)$ | $(1,1)$ |
| --- | --- | --- | --- | --- |
| $0$ | $(1,0)$ | $(1,0)$ | $(0,1)$ | $(0,1)$ |
| $1$ | $(0,1)$ | $(1,0)$ | $(0,1)$ | $(1,0)$ |

Timing and information change the strategy sets. A strategy for an informed second mover gives an action for every history they might observe.

#### PS2 Q4: Third-party lab observation (Parts 2.4–2.6 & testing rationality)

> **Original question**

**4 Third party observation of a game**

Suppose that you run an experiment in a laboratory with real money in which there are many pairs of players and the game has the following structure. Each player $i$ has three actions $\{L_i,M_i,H_i\}$. The money each player $i$ receives for the different action pairs is (in a game with player $j$) is described in the matrix below:

| Player 2 / Player 1 | $L_1$ | $M_1$ | $H_1$ |
| --- | --- | --- | --- |
| $L_2$ | \$8, \$8 | \$30, \$10 | \$15, \$1 |
| $M_2$ | \$10, \$30 | \$18, \$18 | \$20, \$4 |
| $H_2$ | \$1, \$15 | \$4, \$20 | \$5, \$5 |

Your experiment is a simultaneous game with each player picking their actions simultaneously and independently. You observe the outcomes of the games and ever player $i$ in the sample pick the action $M_i$.

**2.4** Does the observed behavior reject a game theoretic explanation? Explain your answer.

**2.5** Clearly define and explain the idea of a normal form of a game.

**2.6** Postulate an explanation for the behavior observed in the experiment and create a normal form of this game with the unique Nash equilibrium of $\{M_1,M_2\}$.

Can we use empirical data from an experiment of this form to test if the players are rational? Explain.

> **Walkthrough**

In a simultaneous lab experiment with real money, pairs choose from $\{L_i,M_i,H_i\}$ with dollar table below, and **every** subject plays $M_i$:

| P2 / P1 | $L_1$ | $M_1$ | $H_1$ |
| --- | --- | --- | --- |
| $L_2$ | $\$8, \$8$ | $\$30, \$10$ | $\$15, \$1$ |
| $M_2$ | $\$10, \$30$ | $\$18, \$18$ | $\$20, \$4$ |
| $H_2$ | $\$1, \$15$ | $\$4, \$20$ | $\$5, \$5$ |

- **2.4 Does universal $M_i$ reject a game-theoretic explanation?** **No.** First check the own-money game under both possible conventions for which dollar amount belongs to whom (since the table doesn’t specify):
  - *Reading A (first $\$$ = row player / Player 2):* Against $M$, switching to $L$ yields $\$30>\$18$. Here $H$ is strictly dominated by $M$, leaving $(L_1,M_2)$, $(M_1,L_2)$, and a mixed NE where each plays $L$ with probability $6/7$.
  - *Reading B (first $\$$ = Player 1 / column player):* Against $M$, switching to $H$ yields $\$20>\$18$. Here $L$ is strictly dominated by $M$, and then $M$ is strictly dominated by $H$, leaving $(H_1,H_2)$ $(\$5,\$5)$ as the unique NE.

  Under **either** reading, $(M_1,M_2)$ is not a Nash equilibrium of the *money* game. However, game theory specifies payoffs as **utilities representing preferences over outcomes**, not dollars. The experimenter controls money payments, not subjects’ social or fairness preferences. Thus the data reject only the **joint hypothesis** that players maximize *own money only* and play a Nash equilibrium—not game theory itself.
- **2.5 Define and explain the normal form.** A normal-form game is $G=(N,\{S_i\}_{i\in N},\{u_i\}_{i\in N})$, where $N$ is the set of players, $S_i$ is player $i$’s set of complete contingent strategies, and $u_i:\prod_j S_j\to\mathbb{R}$ is a utility representation of $i$’s preferences over the resulting outcomes (ordinal for pure-strategy NE, von Neumann–Morgenstern when randomization or beliefs enter). It models players as choosing full plans simultaneously and independently; timing/information enter only via what $S_i$ can condition on. Here $N=\{1,2\}$, $S_i=\{L_i,M_i,H_i\}$, and $u_i$ measures how subject $i$ values the dollar pair $(x_1,x_2)$, not automatically $x_i$ alone.
- **2.6 Social-preference explanation yielding unique NE $(M_1,M_2)$, and testing rationality.**
  In the money table, $(M_1,M_2)$ is the unique cell giving both subjects high, equal earnings ($\$18,\$18$), whereas off-diagonal high cells are starkly unequal ($\$30$ vs $\$10$, $\$20$ vs $\$4$). Postulate **Charness–Rabin social-welfare preferences**:
  $$u_i(x_1,x_2)=x_1+x_2+\min\{x_1,x_2\}.$$
  Because $u_i$ is symmetric in $(x_1,x_2)$, both players receive the exact same utility regardless of Reading A vs. Reading B:

  | P2 / P1 | $L_1$ | $M_1$ | $H_1$ |
  | --- | --- | --- | --- |
  | $L_2$ | (24, 24) | (**50**, **50**) | (17, 17) |
  | $M_2$ | (**50**, **50**) | (**54**, **54**) | (**28**, **28**) |
  | $H_2$ | (17, 17) | (**28**, **28**) | (15, 15) |

  For both players, $M_i=(50,54,28)$ **strictly dominates** both $L_i=(24,50,17)$ and $H_i=(17,28,15)$, so IDSDS uniquely leaves $(M_1,M_2)$ as the sole NE (pure or mixed). *(Norm-following utility $u_i=\text{own }\$-c\cdot\mathbf{1}\{a_i\neq M_i\}$ with $c>12$ also works.)*
  - *Can such data test rationality alone?* **No.** Rationality means best-responding given *some* complete, transitive preferences and beliefs. Since preferences are unobserved and part 2.6 shows that *any* observed choice profile can be rationalized as a unique dominant-strategy NE by choosing $u_i$ suitably, a single one-shot game cannot refute rationality by itself—it tests only rationality *jointly* with a specific payoff/belief model. Testing rationality requires cross-situation restrictions (varying payoffs across games to test revealed-preference consistency under one fixed utility function, eliciting beliefs separately, or including one-person choices).

> **What to write**

**2.4 Does the observation reject game theory?**

No. A normal-form payoff represents preferences, and the table reports money only. Players could value fairness or social welfare in addition to their own money. For example, if the first dollar amount belongs to the row player, Player 2, then at $(M_1,M_2)$ each gets 18, but Player 2 gets 30 by switching to $L_2$. The observation is not a Nash equilibrium under own-money-only preferences. That rejects the joint assumption of own-money maximization and Nash equilibrium, not game theory with unspecified preferences.

**2.5 Define normal form**

A normal-form game is $G=(N,(S_i),(u_i))$. It specifies the players $N$, each player's strategy set $S_i$, and each player's payoff function $u_i$ for every strategy profile. In a simultaneous game each strategy is an action. In a sequential game a strategy is a complete contingent plan. Payoffs represent preferences over outcomes, not necessarily dollar amounts.

**2.6 Explain the observed behavior and give a normal form**

One possible explanation is that both players care about total earnings and about the lower-paid person. Let each player's utility from dollar amounts $(x_1,x_2)$ be
$$u_i(x_1,x_2)=x_1+x_2+\min\{x_1,x_2\}.$$
This function is symmetric in the two dollar amounts, so the answer does not depend on which amount is assigned to which player. The resulting game is

| Player 2 / Player 1 | $L_1$ | $M_1$ | $H_1$ |
| --- | --- | --- | --- |
| $L_2$ | $(24,24)$ | $(50,50)$ | $(17,17)$ |
| $M_2$ | $(50,50)$ | $(54,54)$ | $(28,28)$ |
| $H_2$ | $(17,17)$ | $(28,28)$ | $(15,15)$ |

For each player, $M_i$ strictly dominates both $L_i$ and $H_i$. Therefore $(M_1,M_2)$ is the unique Nash equilibrium.

**Rationality.** These data alone cannot test rationality because the players' preferences and beliefs are unobserved. They can test a specified model of preferences, such as own-money maximization, but not rationality without further restrictions or observations across situations.

#### PS2 Q5: Subgame perfect Nash equilibrium (Parts 1–3)

> **Original question**

**5 Subgame Perfect Nash Equilibrium**

Consider the following sequential game. Player 1 acts first and picks an action in the set $\{L_1,M_1,H_1\}$ and then after observing player 2’s action, Player 1 takes an action in $\{U_2,D_2\}$. The payoffs if the players are as follows:

| Outcome | $u_1$ | $u_2$ |
| --- | ---: | ---: |
| $(L_1,U_2)$ | 10 | 10 |
| $(L_1,D_2)$ | 1 | 11 |
| $(M_1,U_2)$ | 5 | 5 |
| $(M_1,D_2)$ | 2 | 6 |
| $(H_1,U_2)$ | 1 | 4 |
| $(H_1,D_2)$ | 3 | 5 |

1. Find the Normal Form of the game.

2. Draw the Normal From game matrix and find all Nah Equilibrium

3. Draw the Game Tree for this game and find all Subgame Perfect Nash Equilibrium.

> **Walkthrough**

*(Prompt typo note: the problem states “after observing player 2’s action, Player 1 takes an action in $\{U_2,D_2\}$”; the subscripts confirm **Player 1** moves first from $\{L_1,M_1,H_1\}$, and then **Player 2** observes that move and chooses from $\{U_2,D_2\}$.)* Payoffs are:
$$(L_1,U_2)\mapsto(10,10),\quad (L_1,D_2)\mapsto(1,11),\quad (M_1,U_2)\mapsto(5,5),$$
$$(M_1,D_2)\mapsto(2,6),\quad (H_1,U_2)\mapsto(1,4),\quad (H_1,D_2)\mapsto(3,5).$$

- **1. Normal form:** $N=\{1,2\}$, $S_1=\{L_1,M_1,H_1\}$. Player 2 has 3 information sets (after $L_1,M_1,H_1$) with 2 actions each, giving $|S_2|=2^3=8$ contingent plans $x_Lx_Mx_H$ with $x_k\in\{U_2,D_2\}$ (abbreviated $UUU,\ldots,DDD$):
  $$S_2=\{UUU,UUD,UDU,UDD,DUU,DUD,DDU,DDD\},\qquad u_i(k_1,x_Lx_Mx_H)=u_i(k_1,x_k).$$
- **2. Normal-form matrix and all Nash equilibria:**

  | P1/P2 | $UUU$ | $UUD$ | $UDU$ | $UDD$ | $DUU$ | $DUD$ | $DDU$ | $DDD$ |
  | --- | --- | --- | --- | --- | --- | --- | --- | --- |
  | $L_1$ | (**10**,10) | (**10**,10) | (**10**,10) | (**10**,10) | (1,**11**) | (1,**11**) | (1,**11**) | (1,**11**) |
  | $M_1$ | (5,5) | (5,5) | (2,**6**) | (2,**6**) | (**5**,5) | (**5**,5) | (**2**,**6**) | (2,**6**) |
  | $H_1$ | (1,4) | (3,**5**) | (1,4) | (3,**5**) | (1,4) | (3,**5**) | (1,4) | (**3**,**5**) |

  Player 2 strictly prefers $D_2$ at every node ($11>10$, $6>5$, $5>4$), so she must play $D_2$ on the equilibrium path. Testing each Player 1 move:
  - $L_1$ yields $1$ when P2 plays $D_2$ after $L_1$, but $M_1$ guarantees at least $2$, so no NE plays $L_1$.
  - $M_1$ yields $2$ (with $D_2$ after $M_1$); deterring $L_1$ needs $D_2$ after $L_1$ (else $10>2$) and deterring $H_1$ needs $U_2$ after $H_1$ (else $3>2$), giving **$(M_1,D_2D_2U_2)$** with payoffs $(2,6)$.
  - $H_1$ yields $3$ (with $D_2$ after $H_1$); deterring $L_1$ and $M_1$ needs $D_2$ after both, giving **$(H_1,D_2D_2D_2)$** with payoffs $(3,5)$.
  *(Off-path mixed NE: Player 1 never mixes because her payoffs $(1,2,3)$ under $D_2$ differ; Player 2 can randomize off-path provided $1+9\Pr(U\mid L)\le 2$ and $3-2\Pr(U\mid H)\le 2$ for outcome $(M_1,D_2)$, or $\Pr(U\mid L)\le 2/9$ and $\Pr(U\mid M)\le 1/3$ for $(H_1,D_2)$.)*
- **3. Game tree and SPNE:** Shown in the right panel of the PS2 trees figure above. By backward induction, Player 2 chooses $D_2$ in all three subgames ($11>10, 6>5, 5>4$), leaving Player 1 with $1,2,3$ from $L_1,M_1,H_1$. Player 1 chooses $H_1$. The **unique SPNE** is **$(H_1, D_2D_2D_2)$** with payoffs $(3,5)$. The other pure NE, $(M_1,D_2D_2U_2)$, is **not subgame perfect** because it rests on Player 2’s **incredible threat** to play $U_2$ after $H_1$; if $H_1$ were ever reached, Player 2 would play $D_2$ ($5>4$).

> **What to write**

**1. Normal form**

The sentence assigning the second move to Player 1 conflicts with the action labels and payoffs. Interpreting the second mover as Player 2, as the labels $U_2,D_2$ indicate, Player 1 chooses from $S_1=\{L_1,M_1,H_1\}$. Player 2 has three information sets and specifies one action after each:
$$S_2=\{UUU,UUD,UDU,UDD,DUU,DUD,DDU,DDD\}.$$
The positions correspond in order to responses after $L_1,M_1,H_1$.

**2. Normal-form matrix and Nash equilibria**

| P1/P2 | $UUU$ | $UUD$ | $UDU$ | $UDD$ | $DUU$ | $DUD$ | $DDU$ | $DDD$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $L_1$ | $(10,10)$ | $(10,10)$ | $(10,10)$ | $(10,10)$ | $(1,11)$ | $(1,11)$ | $(1,11)$ | $(1,11)$ |
| $M_1$ | $(5,5)$ | $(5,5)$ | $(2,6)$ | $(2,6)$ | $(5,5)$ | $(5,5)$ | $(2,6)$ | $(2,6)$ |
| $H_1$ | $(1,4)$ | $(3,5)$ | $(1,4)$ | $(3,5)$ | $(1,4)$ | $(3,5)$ | $(1,4)$ | $(3,5)$ |

The pure Nash equilibria are $(M_1,DDU)$ and $(H_1,DDD)$, with payoffs $(2,6)$ and $(3,5)$.

There are also mixed-strategy equilibria in which Player 1 chooses either $M_1$ or $H_1$ for sure and Player 2 may randomize at off-path nodes:
- For outcome $(M_1,D_2)$, Player 2 chooses $D_2$ after $M_1$. Let $p_L$ and $p_H$ be the probabilities of $U_2$ after $L_1$ and $H_1$. Equilibrium requires $p_L\le1/9$ and $p_H\ge1/2$.
- For outcome $(H_1,D_2)$, Player 2 chooses $D_2$ after $H_1$. Equilibrium requires $p_L\le2/9$ and $p_M\le1/3$, where $p_M$ is the probability of $U_2$ after $M_1$.

**3. Game tree and subgame-perfect equilibrium**

Player 1 chooses $L_1,M_1,H_1$. At each resulting node, Player 2 chooses $U_2$ or $D_2$ and the payoff is given in the prompt.

Backward induction gives Player 2's choices $D_2$ after $L_1$ because $11>10$, after $M_1$ because $6>5$, and after $H_1$ because $5>4$. Player 1 then compares payoffs $1,2,3$ and chooses $H_1$. The unique subgame-perfect equilibrium is $(H_1,DDD)$, with payoffs $(3,5)$.

The other pure Nash equilibrium $(M_1,DDU)$ is not subgame perfect. Its off-path instruction to play $U_2$ after $H_1$ is an incredible threat because Player 2 would choose $D_2$ in that subgame.

### Beliefs at information sets

A **belief** is a player’s probability distribution over nodes inside an information set when she cannot distinguish them. In a perfect-information tree (like Midterm Q2 Part 1, PS2 Q2, and PS2 Q5), every decision node is a singleton information set, so there is no uncertainty about prior moves. In imperfect-information or Bayesian games (Chapter 8), players optimize against beliefs given by the common prior and opponents’ strategies.

> **Try it.** Player 1 chooses $L$ or $R$. Player 2 observes and then chooses $U$ or $D$. Player 2 gets 3 after $(L,U)$ and 1 after $(L,D)$, then 0 after $(R,U)$ and 2 after $(R,D)$. What does player 2 plan in an SPNE?
>
> **Answer.** After $L$, choose $U$ since $3>1$. After $R$, choose $D$ since $2>0$. The complete plan is $UD$.

## 4. Market games, efficiency, and equity

> How do we tell whether trade or production creates total gains, and whether those gains are distributed fairly?

**Course references.** Notes 4.2, 4.4–4.7 and 5.2, 2026 Midterm Question 3, December 10 review notes.

### Separate total value from who receives it

A competitive market gives buyers and sellers opportunities to trade at a price. A buyer’s **willingness to pay** (WTP) is the most they would pay for a unit. A seller’s **willingness to sell** (WTS) is the least they would accept. Consumer surplus is $CS=WTP-price$. Producer surplus is $PS=price-WTS$. Total surplus is $TS=CS+PS$, the combined gain from trade.

An allocation is **Pareto efficient** if there is no feasible alternative that makes someone better off without making anyone worse off. Pareto efficiency describes whether easy gains remain, not whether the distribution is fair. **Equity** requires an explicit fairness criterion—such as Rawlsian maximin (maximizing the payoff of the worst-off person), minimizing payoff differences, or comparing consumer vs. producer shares. Different criteria can rank allocations differently.

### Worked example: identify gains from trade

A buyer values one unit at 12 dollars and a seller would accept at least 5 dollars. If the sale price is 8 dollars, then $CS=12-8=4$ and $PS=8-5=3$. Total surplus is $7$, equal to the buyer’s and seller’s combined gain $12-5$. The price divides the surplus, while the gap between value and cost determines its total size.

If price rises to 11, the buyer gets surplus of 1 and the seller gets 6. Total surplus remains $7$ as long as the unit still trades and there are no additional costs. A price transfer between buyer and seller changes distribution, not total surplus.

### Exchange versus production

In a pure exchange setting, existing goods are reallocated among consumers. With well-behaved preferences and competitive trade, no production distortion arises; only information problems (adverse selection) or transaction costs prevent gains from trade.

With production and market power, firms choose quantities and account for how extra output lowers the market price. The result is $P>MC$, where $MC$ is marginal cost. An efficient quantity instead expands production until willingness to pay equals marginal cost ($P=MC$). Units where $P>MC$ would create surplus if produced, so stopping early leaves **deadweight loss** (DWL): gains from mutually beneficial trades that never occur.

### Worked example: identify the missing trades

Suppose buyers value three successive units at 12, 9, and 6 dollars. The corresponding units cost 3, 5, and 7 dollars to produce.

| Unit | Buyer’s value | Cost to make it | Gain if produced and traded |
| ---: | ---: | ---: | ---: |
| 1 | 12 | 3 | $12-3=9$ |
| 2 | 9 | 5 | $9-5=4$ |
| 3 | 6 | 7 | $6-7=-1$ |

1. **Find the efficient quantity.** Make units 1 and 2 because each adds positive surplus. Total surplus is $9+4=13$. Making unit 3 would lower it to $12$.
2. **Compare with what actually trades.** If a firm with market power produces only unit 1, total surplus is $9$.
3. **Identify the lost surplus.** The missing second unit would contribute $4$, so $DWL=13-9=4$. Chapter 5 does the same comparison with continuous demand and cost curves.

In the **fixed endowment** version of Midterm Q3 (3.6b), firms already hold the goods, so the benchmark is the best allocation of those available units given willingness to sell. In the **production** version (3.5–3.6a), the benchmark asks both how many units should be produced and who should consume them.

> **Try it.** A buyer’s WTP is 9, a seller’s WTS is 4, and price is 6 dollars. Find each surplus and total surplus.
>
> **Answer.** Consumer surplus is $3$, producer surplus is $2$, and total surplus is $5$, equal to $9-4$.

## 5. Cournot: firms choose quantities

> If each firm chooses how much to produce while anticipating the quantities produced by its rivals, how do we find the equilibrium and measure the inefficiency it creates?

**Course references.** Notes 4.7, Problem Set 3 (Q1–Q4), 2026 Midterm Question 3 (3.1–3.5).

### Start with the pieces of the problem

Cournot is a simultaneous quantity-setting game. Total market output is $Q=\sum_i q_i$, and inverse demand $P(Q)$ gives the market price. Firm $i$’s profit is
$$\pi_i(q_i,Q_{-i})=P(q_i+Q_{-i})q_i-C_i(q_i),$$
where $q_i$ is firm $i$’s output, $Q_{-i}=\sum_{j\neq i}q_j$ is rivals’ combined output, and $C_i$ is cost. A **best response** maximizes $\pi_i$ holding $Q_{-i}$ fixed, subject to $q_i\ge 0$. A **Cournot equilibrium** is a profile where every firm chooses a best response to the others.

Always hold $Q_{-i}$ fixed when differentiating with respect to $q_i$, and apply symmetry only *after* deriving the best-response functions. Check nonnegativity ($q_i\ge 0$): if the unconstrained root is negative, the corner best response is $q_i=0$.

### Worked example: 2026 Midterm Question 3 (Parts 3.1–3.5)

> **Original question**

**3 Duopoly**

Let begin by considering a Cournot duopoly. Each firm $i$ has the cost function $C(q_i)=q_i^2$. Market inverse $P(Q)=20-Q$.

**3.1** Write the profit of the arbitrary firm $i$.

**3.2** Find the best response function for firm $i$ and graph it on the $q_i\times q_j$ plane.

**3.3** Find the Cournot equilibrium quantity $q^c$ and market price $p^c=P(2q^c)$

**3.4** Graph the market outcome on the $p\times Q$ plane.

**3.5** Find an expression for the each firm’s profits, the Consumer Surplus (CS),Total Surplus (TS) and Dead weight Loss (DWL).

> **Walkthrough**

Two firms face inverse demand $P(Q)=20-Q$, with cost $C(q_i)=q_i^2$ (marginal cost $MC_i(q_i)=2q_i$).

- **3.1 Profit of arbitrary firm $i$:** With $Q=q_1+q_2$,
  $$\pi_i(q_i,q_j)=(20-q_1-q_2)q_i-q_i^2.$$
- **3.2 Best-response function and $q_i\times q_j$ graph:** Differentiating with respect to $q_i$ (second derivative is $-4<0$, strictly concave):
  $$\frac{\partial\pi_i}{\partial q_i}=20-2q_i-q_j-2q_i=0\quad\Longrightarrow\quad r_i(q_j)=\max\left\{\frac{20-q_j}{4},\,0\right\}.$$
  On the $q_1\times q_2$ plane, Firm 1’s reaction line runs from $(5,0)$ to $(0,20)$ (and stays at $q_1=0$ for $q_2\ge 20$); Firm 2’s runs from $(0,5)$ to $(20,0)$.

![Midterm Q3.2 best-response functions intersecting at the Cournot Nash equilibrium $(4,4)$.](Figures/Midterm_Q3_BR.png)

- **3.3 Cournot equilibrium quantity $q^c$ and price $p^c=P(2q^c)$:** Both lines cross in the interior; subtracting $4q_1+q_2=20$ and $q_1+4q_2=20$ yields $3(q_1-q_2)=0$, so $q_1=q_2=q^c$:
  $$q^c=\frac{20-q^c}{4}\implies 5q^c=20\implies q^c=4,\qquad Q^c=2q^c=8,\qquad p^c=20-8=12.$$
- **3.4 Graph the market outcome on the $p\times Q$ plane:** Each firm supplies $q_i=p/2$ from $p=MC_i=2q_i$, so industry marginal cost / supply is $Q=p/2+p/2=p$, i.e. $p=Q$. The official Answer Key also illustrates the two firms’ individual marginal cost curves sequentially on the $Q$ axis: $MC_1=2q_1$ from $Q=0$ to $4$ (reaching $MC=8$) and shifted $MC_2=2(Q-4)$ from $Q=4$ to $8$ (reaching $MC=8$), with market price $p^c=12$ above marginal cost $8$ at $Q^c=8$ (see the left panel of the market-outcome figure in Chapter 6).
- **3.5 Profits, CS, PS, TS, and DWL:**
  - *Firm profit:* $\pi_i^c=12(4)-4^2=48-16=32$ each ($\pi_1+\pi_2=64$).
  - *Consumer surplus:* $CS=\frac{1}{2}(20-12)(8)=32$.
  - *Producer surplus:* Either sum profits ($32+32=64$) or compute the geometric area between $p^c=12$ and industry supply $p=Q$ up to $Q^c=8$ (rectangle plus lower triangle, as in the Answer Key):
    $$PS=(12-8)(8)+\frac{1}{2}(8^2)=32+32=64.$$
  - *Total surplus:* $TS=CS+PS=32+64=96$.
  - *Deadweight loss:* Setting demand equal to industry supply $20-Q=Q$ gives the efficient output $Q^*=10$ at $p^*=10$ (where $TS^*=\frac12(20)(10)=100$). Between $Q^c=8$ and $Q^*=10$, the DWL triangle has height $12-8=4$ and width $10-8=2$:
    $$DWL=\frac{1}{2}(4)(2)=4=100-96.$$

![Midterm Q3.5 welfare outcome: demand and industry marginal cost meet at $(10,10)$, leaving DWL $=4$ between $8$ and $10$ units.](Figures/Cournot_Welfare.png)

*(Parts 3.6a and 3.6b comparing Cournot with perfect competition and a fixed endowment $q^c=4$ are worked out in full in Chapter 6.)*

> **What to write**

**3.1** $\pi_i(q_i,q_j)=(20-q_i-q_j)q_i-q_i^2$.

**3.2** $\partial\pi_i/\partial q_i=20-q_j-4q_i$ and $\partial^2\pi_i/\partial q_i^2=-4$, so $BR_i(q_j)=\max\{0,(20-q_j)/4\}$. On axes $(q_1,q_2)$ draw Firm 1’s line from $(0,20)$ to $(5,0)$ and Firm 2’s line from $(0,5)$ to $(20,0)$. Each continues along the axis where its own output is zero. Mark $(4,4)$.

**3.3** $q^c=(20-q^c)/4$, so $q^c=4$ per firm, $Q^c=8$, and $p^c=12$.

**3.4** Put $Q$ horizontally and $p$ vertically. Draw $p=20-Q$ and label Cournot at $(8,12)$. Mark industry $MC=Q$, with $MC=8$ at $Q=8$ and competitive benchmark $(10,10)$. Shade the triangle between demand and marginal cost for $8\le Q\le10$.

**3.5** Each firm earns $\pi_i^c=12(4)-4^2=32$. Then $CS=\frac12(20-12)8=32$, $PS=2(32)=64$, and $TS=96$. The lost-surplus triangle is $DWL=\frac12(10-8)(12-8)=4$.

### Worked examples: Problem Set 3 — Cournot with quadratic cost (Q1–Q2)

Problem Set 3 uses $P(Q)=200-Q$ and $C(q_i)=cq_i^2/2$ ($c>0$, so $MC_i(q_i)=cq_i$). Part 1 solves $n=2$ firms (`1.a`–`1.e`); Part 2 solves general $n$ firms (`2.a`–`2.e`). *(Setting $n=2$ in Part 2 recovers Part 1; replacing $200$ by $20$ and setting $c=2$ recovers Midterm Q3.)*

#### Part 1 (1.a–1.e): Basic Cournot duopoly ($n=2$)

> **Original question**

**1 Basic Cournot duopoly**

Let begin by considering a Cournot duopoly. Each firm $i$ has the cost function $C(q_i)=cq_i^2/2$, where $c>0$. Market inverse $P(Q)=200-Q$.

**1.a** Write the profit of the arbitrary firm $i$.

**1.b** Find the best response function for firm $i$ and graph it on the $q_i\times q_j$ plane.

**1.c** Find the Cournot equilibrium quantity $q^c$ and market price $p^c=P(2q^c)$.

**1.d** Graph the market outcome on the $p\times Q$ plane.

**1.e** Find an expression for the each firm's profits, the Consumer Surplus (CS), Total Surplus (TS) and Dead weight Loss (DWL).

> **Walkthrough**

- **1.a Profit:** $\pi_i(q_i,q_j)=(200-q_i-q_j)q_i-\frac{c}{2}q_i^2$.
- **1.b Best response and graph:** $\partial^2\pi_i/\partial q_i^2=-(2+c)<0$, so FOC is sufficient:
  $$\frac{\partial\pi_i}{\partial q_i}=200-2q_i-q_j-cq_i=0\quad\Longrightarrow\quad BR_i(q_j)=\max\left\{\frac{200-q_j}{2+c},\,0\right\}.$$
  On the $q_i\times q_j$ plane, $BR_i$ is downward-sloping with own-axis intercept $\frac{200}{2+c}$ and rival-axis intercept $200$, and slope $-\frac{1}{2+c}$ (strategic substitutes).
- **1.c Equilibrium quantity and price:** Imposing symmetry $q_i=q_j=q^c$ (uniquely forced since subtracting the two FOCs gives $(1+c)(q_1-q_2)=0$):
  $$(2+c)q^c=200-q^c\implies q^c=\frac{200}{3+c},\qquad Q^c=\frac{400}{3+c},\qquad p^c=200-\frac{400}{3+c}=\frac{200(1+c)}{3+c}.$$
- **1.d Market outcome on the $p\times Q$ plane:** Each firm sets $p=cq_i\implies q_i=p/c$, so industry supply is $Q=2p/c$, i.e. $p=\frac{c}{2}Q$. Efficient output solves $200-Q=\frac{c}{2}Q$, giving $Q^*=\frac{400}{2+c}>Q^c$ and $p^*=\frac{200c}{2+c}<p^c$.
- **1.e Profits, CS, TS, and DWL:**
  - *Profit:* $\pi^c=q^c\big(p^c-\tfrac{c}{2}q^c\big)=\frac{200}{3+c}\cdot\frac{200(1+c)-100c}{3+c}=\frac{20000(2+c)}{(3+c)^2}$.
  - *Consumer surplus:* Since demand has slope $-1$, $CS=\frac12(200-p^c)Q^c=\frac12(Q^c)^2=\frac{80000}{(3+c)^2}$.
  - *Total surplus:* $TS=CS+2\pi^c=\frac{80000+40000(2+c)}{(3+c)^2}=\frac{40000(4+c)}{(3+c)^2}$.
  - *Deadweight loss:* Maximum total surplus is $TS^*=\frac12(200)Q^*=\frac{40000}{2+c}$. Thus
    $$DWL=TS^*-TS=40000\frac{(3+c)^2-(4+c)(2+c)}{(2+c)(3+c)^2}=\frac{40000}{(2+c)(3+c)^2}.$$
  *(Quick check at $c=2$: $q^c=40, p^c=120, \pi^c=3200, CS=3200, TS=9600, TS^*=10000, DWL=400$—exactly $10\times$ quantities and $100\times$ surpluses of Midterm Q3.)*

> **What to write**

**1.a** Let $Q=q_i+q_j$. Then
$$\pi_i(q_i,q_j)=(200-q_i-q_j)q_i-\frac c2q_i^2.$$

**1.b** Hold $q_j$ fixed. Since $\partial^2\pi_i/\partial q_i^2=-(2+c)<0$, the first-order condition gives the maximum:
$$200-2q_i-q_j-cq_i=0,\qquad BR_i(q_j)=\max\left\{\frac{200-q_j}{2+c},0\right\}.$$
Draw $q_j$ on the vertical axis and $q_i$ on the horizontal axis. Firm $i$'s best response joins $(200/(2+c),0)$ to $(0,200)$. Firm $j$'s best response is the mirror line. Their intersection is the Cournot equilibrium. If restricting attention to the positive-output portion, the first line's slope is $-(2+c)$ in this plotting convention.

**1.c** By symmetry, put $q_i=q_j=q^c$ in the best response:
$$(2+c)q^c=200-q^c,\quad q^c=\frac{200}{3+c},\quad Q^c=\frac{400}{3+c},\quad p^c=\frac{200(1+c)}{3+c}.$$

**1.d** Draw inverse demand $p=200-Q$ and industry supply $p=cQ/2$. Mark Cournot at $(Q^c,p^c)$. Their intersection is the efficient point:
$$Q^*=\frac{400}{2+c},\qquad p^*=\frac{200c}{2+c}.$$
Label $Q^c<Q^*$, consumer surplus above $p^c$, producer surplus between $p^c$ and supply up to $Q^c$, and deadweight loss between demand and supply from $Q^c$ to $Q^*$.

**1.e** Each firm earns
$$\pi_i^c=q^c\left(p^c-\frac c2q^c\right)=\frac{20000(2+c)}{(3+c)^2}.$$
There are two firms. Thus
$$CS=\frac12(200-p^c)Q^c=\frac{80000}{(3+c)^2},\qquad TS=CS+2\pi_i^c=\frac{40000(4+c)}{(3+c)^2}.$$
Efficient total surplus is $TS^*=\frac12(200)Q^*=\frac{40000}{2+c}$. Therefore
$$DWL=TS^*-TS=\frac{40000}{(2+c)(3+c)^2}.$$
Check at $c=2$: $q^c=40$, $p^c=120$, $\pi_i=3200$, $CS=3200$, $TS=9600$, and $DWL=400$.

#### Part 2 (2.a–2.e): $n$-firm Cournot oligopoly

> **Original question**

**2 Basic Cournot oligopoly**

Let now consider a Cournot oligopoly with $n$ firms. Each firm $i$ has the cost function $C(q_i)=cq_i^2/2$, where $c>0$. Market inverse $P(Q)=200-Q$.

**2.a** Write the profit of the arbitrary firm $i$.

**2.b** Find the best response function for firm $i$ and graph it on the $q_i\times Q_{-i}$ plane.

**2.c** Find the Cournot equilibrium quantity $q^c$ and market price $p^c=P(nq^c)$.

**2.d** Graph the market outcome on the $p\times Q$ plane.

**2.e** Find an expression for the each firm's profits, the Consumer Surplus (CS), Total Surplus (TS) and Dead weight Loss (DWL).

> **Walkthrough**

- **2.a Profit:** With $Q_{-i}=\sum_{j\neq i}q_j$, $\pi_i(q_i,Q_{-i})=(200-q_i-Q_{-i})q_i-\frac{c}{2}q_i^2$.
- **2.b Best response and $q_i\times Q_{-i}$ graph:** Identical algebra gives
  $$BR_i(Q_{-i})=\max\left\{\frac{200-Q_{-i}}{2+c},\,0\right\}.$$
  Firm $i$ depends only on the aggregate rival output $Q_{-i}$. On the $q_i\times Q_{-i}$ plane, $BR_i$ runs from $(0,200)$ to $(\frac{200}{2+c},0)$ and crosses the symmetry ray $Q_{-i}=(n-1)q_i$ at $(q^c,(n-1)q^c)$.
- **2.c Equilibrium quantity and price:** Setting $Q_{-i}=(n-1)q^c$ yields $(2+c)q^c=200-(n-1)q^c$, so
  $$q^c=\frac{200}{n+1+c},\qquad Q^c=\frac{200n}{n+1+c},\qquad p^c=\frac{200(1+c)}{n+1+c}.$$
  As $n\to\infty$, $q^c\to 0$, $Q^c\to 200$, and $p^c\to 0$.
- **2.d Market outcome on the $p\times Q$ plane:** Industry supply is $Q=np/c$, i.e. $p=\frac{c}{n}Q$, which flattens as $n$ rises. Efficiency requires $200-Q=\frac{c}{n}Q$, giving $Q^*=\frac{200n}{n+c}$ and $p^*=\frac{200c}{n+c}$.
- **2.e Expressions for $\pi^c$, CS, TS, and DWL:**
  $$\pi^c=q^c\left(p^c-\frac{c}{2}q^c\right)=\frac{20000(2+c)}{(n+1+c)^2},\qquad CS=\frac12(Q^c)^2=\frac{20000n^2}{(n+1+c)^2},$$
  $$TS=CS+n\pi^c=\frac{20000n(n+2+c)}{(n+1+c)^2}.$$
  With $TS^*=\frac12(200)Q^*=\frac{20000n}{n+c}$ and writing $m=n+c$, notice $(m+1)^2-m(m+2)=1$, so
  $$DWL=TS^*-TS=20000n\left[\frac{1}{m}-\frac{m+2}{(m+1)^2}\right]=\frac{20000n}{(n+c)(n+1+c)^2}.$$
  *(Example check at $c=1, n=3$, shown below: $q^c=40, Q^c=120, p^c=80, Q^*=150, p^*=50, \pi^c=4800, CS=7200, TS=21600, TS^*=22500, DWL=900$.)*

![PS3 Q1–Q2 best-response symmetry intersection and market surplus/DWL diagram (illustrated for $c=1, n=3$).](Figures/PS3_Q1_Q2_Cournot.png)

> **What to write**

**2.a** Let $Q_{-i}=\sum_{j\ne i}q_j$ be the combined output of the other firms. Then
$$\pi_i(q_i,Q_{-i})=(200-q_i-Q_{-i})q_i-\frac c2q_i^2.$$

**2.b** Differentiate with respect to $q_i$ while holding $Q_{-i}$ fixed. The profit is strictly concave:
$$200-Q_{-i}-(2+c)q_i=0,\qquad BR_i(Q_{-i})=\max\left\{\frac{200-Q_{-i}}{2+c},0\right\}.$$
On the $q_i\times Q_{-i}$ plane, put $q_i$ on the horizontal axis and $Q_{-i}$ on the vertical axis. Draw the positive segment from $(200/(2+c),0)$ to $(0,200)$. Mark the symmetry ray $Q_{-i}=(n-1)q_i$. The intersection is the symmetric equilibrium.

**2.c** At a symmetric equilibrium, $Q_{-i}=(n-1)q^c$. Substituting in the best response yields
$$q^c=\frac{200}{n+1+c},\qquad Q^c=nq^c=\frac{200n}{n+1+c},\qquad p^c=200-Q^c=\frac{200(1+c)}{n+1+c}.$$

**2.d** Draw demand $p=200-Q$ and industry supply $p=cQ/n$. Their intersection, the efficient quantity and price, are
$$Q^*=\frac{200n}{n+c},\qquad p^*=\frac{200c}{n+c}.$$
Mark Cournot at $(Q^c,p^c)$ and label $Q^c<Q^*$. Show consumer surplus, producer surplus, and the deadweight-loss triangle between demand and supply from $Q^c$ to $Q^*$.

**2.e** Per-firm Cournot profit and consumer surplus are
$$\pi_i^c=q^c\left(p^c-\frac c2q^c\right)=\frac{20000(2+c)}{(n+1+c)^2},\qquad CS=\frac12(Q^c)^2=\frac{20000n^2}{(n+1+c)^2}.$$
Aggregate profit is $n\pi_i^c$, so
$$TS=CS+n\pi_i^c=\frac{20000n(n+2+c)}{(n+1+c)^2}.$$
At the efficient quantity, total surplus is
$$TS^*=\frac12(200)Q^*=\frac{20000n}{n+c}.$$
Subtracting gives
$$DWL=TS^*-TS=\frac{20000n}{(n+c)(n+1+c)^2}.$$

### Constant marginal cost (quick formula reference)

If $P(Q)=a-bQ$ ($b>0$) and constant unit cost $c<a$ for $n$ symmetric firms, $\pi_i=(a-c-bQ_{-i}-bq_i)q_i$ gives $BR_i=\max\{\frac{a-c-bQ_{-i}}{2b},0\}$ and
$$q^c=\frac{a-c}{b(n+1)},\qquad Q^c=\frac{n(a-c)}{b(n+1)},\qquad P^c=c+\frac{a-c}{n+1},\qquad DWL=\frac{(a-c)^2}{2b(n+1)^2}.$$

### Worked example: Problem Set 3 — differentiated Cournot (Q3)

> **Original question**

**3 Cournot with Product Differentiation**

Take the inverse demand system
$$P_1(q_1,q_2)=18-q_1-\gamma q_2,\qquad P_2(q_2,q_1)=18-q_2-\gamma q_1.$$
Assume both firms have NO COST of production. Now let us look at the Cournot solution for general $\gamma$ between zero an one.

**2.a** Write out each firm's profit function and label them $\Pi_1(\gamma)$ and $\Pi_2(\gamma)$.

**2.b** Find each firm's best response function by solving $\frac{\partial\Pi_1(\gamma)}{\partial q_1}=0$ for $q_1^\gamma(q_2)$ and $\frac{\partial\Pi_2(\gamma_2,\gamma_1)}{\partial q_2}=0$ for $q_2^\gamma(q_1)$.

**2.c** Graph the best response functions of the firms' on $q_1\times q_2$ space.

**2.d** Find the equilibrium quantities and prices and label them $q_1(\gamma)$, $p_1(\gamma)$ and $q_2(\gamma)$, $p_2(\gamma)$.

> **Walkthrough**

*(Labeled 2.a–2.d in the prompt; 3.a–3.d here.)* Two firms have zero production cost ($C_i=0$) and differentiated inverse demands for $\gamma\in[0,1]$:
$$P_1(q_1,q_2)=18-q_1-\gamma q_2,\qquad P_2(q_2,q_1)=18-q_2-\gamma q_1.$$

- **3.a Profit functions:**
  $$\Pi_1(\gamma)=(18-q_1-\gamma q_2)q_1,\qquad \Pi_2(\gamma)=(18-q_2-\gamma q_1)q_2.$$
- **3.b Best-response functions:** Each profit is strictly concave in own output ($\partial^2\Pi_i/\partial q_i^2=-2<0$), so setting FOCs to zero gives
  $$\frac{\partial\Pi_1(\gamma)}{\partial q_1}=18-2q_1-\gamma q_2=0\implies q_1^\gamma(q_2)=\max\left\{\frac{18-\gamma q_2}{2},\,0\right\},$$
  $$\frac{\partial\Pi_2(\gamma)}{\partial q_2}=18-2q_2-\gamma q_1=0\implies q_2^\gamma(q_1)=\max\left\{\frac{18-\gamma q_1}{2},\,0\right\}.$$
- **3.c Graph on $q_1\times q_2$ space:** $q_1^\gamma(q_2)$ connects $(9,0)$ to $(0,18/\gamma)$ and $q_2^\gamma(q_1)$ connects $(0,9)$ to $(18/\gamma,0)$. As $\gamma$ rises from $0$ (independent monopolies, perpendicular lines at $q_1=9, q_2=9$) toward $1$ (homogeneous Cournot, lines hitting $18$), the lines tilt inward and pull the intersection toward the origin.

![PS3 Q3 product-differentiation best responses at $\gamma=1/2$, compared with homogeneous Cournot $\gamma=1$.](Figures/PS3_Q3_Diff_Cournot.png)

- **3.d Equilibrium quantities, prices, and profits:** Subtracting the two FOCs gives $(2-\gamma)(q_1-q_2)=0$; since $\gamma\le 1<2$, $q_1=q_2=q$ uniquely. Setting $2q=18-\gamma q$ gives
  $$q_1(\gamma)=q_2(\gamma)=\frac{18}{2+\gamma},\qquad p_1(\gamma)=p_2(\gamma)=18-(1+\gamma)\frac{18}{2+\gamma}=\frac{18}{2+\gamma},\qquad \Pi_i(\gamma)=\frac{324}{(2+\gamma)^2}.$$
  Closer substitution (larger $\gamma$) intensifies competition and lowers quantity, price, and profit (from $q=p=9, \Pi=81$ at $\gamma=0$ down to $q=p=6, \Pi=36$ at $\gamma=1$).

> **What to write**

**2.a** With zero production costs,
$$\Pi_1(\gamma)=(18-q_1-\gamma q_2)q_1,\qquad \Pi_2(\gamma)=(18-q_2-\gamma q_1)q_2.$$

**2.b** Each profit is strictly concave in the firm's own quantity. The first-order conditions give
$$q_1^\gamma(q_2)=\max\left\{\frac{18-\gamma q_2}{2},0\right\},\qquad q_2^\gamma(q_1)=\max\left\{\frac{18-\gamma q_1}{2},0\right\}.$$

**2.c** Put $q_1$ horizontally and $q_2$ vertically. Firm 1's positive best-response line runs from $(9,0)$ to $(0,18/\gamma)$ when $\gamma>0$. Firm 2's line runs from $(0,9)$ to $(18/\gamma,0)$. They intersect at the symmetric equilibrium. At $\gamma=0$, the reactions are vertical $q_1=9$ and horizontal $q_2=9$.

**2.d** Subtracting the two first-order conditions gives $(2-\gamma)(q_1-q_2)=0$. Since $0\le\gamma\le1$, the equilibrium is symmetric. Substitute $q_1=q_2=q$ into a first-order condition:
$$q_1(\gamma)=q_2(\gamma)=\frac{18}{2+\gamma},\qquad p_1(\gamma)=p_2(\gamma)=18-(1+\gamma)\frac{18}{2+\gamma}=\frac{18}{2+\gamma}.$$
If profits are also reported, $\Pi_i(\gamma)=324/(2+\gamma)^2$. At $\gamma=0$ each firm acts as a monopolist, earning $q=p=9$. At $\gamma=1$, the products are perfect substitutes in this demand system, with $q=p=6$. Larger $\gamma$ lowers quantity, price, and profit.

### Worked example: Problem Set 3 — Bertrand with increasing marginal cost (Q4)

> **Original question**

**4 Price competition**

Suppose that thre are 2 firms in a Bertrand oligopoly with homogenous products. Each firm $i$ has th cost of production $c(q_i)=q_i^2/2$. The industry demand function is the rectangle
$$D(p)=\begin{cases}0 & p>10,\\10 & p\le10.\end{cases}$$
The if firms price the same then demand is split evenly. Each firm $i$ has th cost of production $c(q_i)=q_i^2/2$. Based on this cost structure a firm will never supply more than their supply function $s(p_i)=p_i$. using this fact we can construct residual demand and firm profit. Firm profit is the piecewise function for prices in the interval $[0,10]$ (I have done all the work for you here):
$$
\pi_i(p_i,p_j)=
\begin{cases}
p_i\min\{p_i,10-p_j\}-\big(\min\{p_i,10-p_j\}\big)^2/2 & p_i>p_j,\\
5p_i-12.5 & p_i=p_j>5,\\
p_i^2/2 & p_i=p_j\le5,\\
p_i^2/2 & p_i<p_j.
\end{cases}
$$

**1.** Because for most prices $p_j$ the best response is not well-defined, instead find the argument of the supremum of the profit responding to the other firm's price. Formally find
$$\phi(p_j)=\arg\sup_{p_i\in[0,10]}\pi_i(p_i,p_j).$$

**2.** Make a formal argument that symmetric prices cannot be a pure strategy Nash equilibrium.

**3.** Make a formal argument that asymmetric prices cannot be a pure strategy Nash equilibrium.

**4.** Use your result from 1 to find the bound of best response prices.

**5.** Solve for the mixed strategy equilibrium using pricing bounds using the answer to 1.

**6.** Solve for the Nash Equilibrium Mixed strategies.

**7.** Calculate the Nash equilibrium expected profits.

> **Walkthrough**

Two firms set prices $p_i\in[0,10]$ simultaneously for a homogeneous good with cost $c(q_i)=q_i^2/2$, rectangular industry demand $D(p)=10$ for $p\le 10$ (and $0$ for $p>10$), and capacity-constrained supply $s(p_i)=p_i$ (since $MC_i=q_i$). The prompt provides the exact piecewise profit function on $[0,10]$:
$$\pi_i(p_i,p_j)=\begin{cases}
p_i\min\{p_i,10-p_j\}-\frac{1}{2}\big(\min\{p_i,10-p_j\}\big)^2 & \text{if } p_i>p_j,\\
5p_i-12.5 & \text{if } p_i=p_j>5,\\
p_i^2/2 & \text{if } p_i=p_j\le 5,\\
p_i^2/2 & \text{if } p_i<p_j.
\end{cases}$$

**Two key properties of $\pi_i$:**

- *(A) Low price ($p_i<p_j$):* $\pi_i=p_i^2/2$, strictly increasing in $p_i$.
- *(B) High price ($p_i>p_j$):* On $p_i\le 10-p_j$, $\pi_i=p_i^2/2$ increases in $p_i$; on $p_i>10-p_j$, $\pi_i=p_i(10-p_j)-\frac12(10-p_j)^2$ is strictly increasing in $p_i$ because $10-p_j>0$ (for $p_j<10$). Thus, conditional on pricing above $p_j<10$, the optimal high price is $p_i=10$, yielding
  $$\pi_i(10,p_j)=10(10-p_j)-\frac{1}{2}(10-p_j)^2=\frac{100-p_j^2}{2}.$$

1. **Supremum response $\phi(p_j)=\arg\sup_{p_i\in[0,10]}\pi_i(p_i,p_j)$.** Compare the three candidate responses to $p_j\in[0,10]$:
   - *Undercut ($p_i<p_j$):* Supremum profit is $p_j^2/2$, approached as $p_i\uparrow p_j$ (notation $p_j^-$) but not attained.
   - *Match ($p_i=p_j$):* Pays $p_j^2/2$ if $p_j\le 5$ and $5p_j-12.5$ if $p_j>5$. Since $\frac{p_j^2}{2}-(5p_j-12.5)=\frac12(p_j-5)^2>0$ for $p_j>5$, matching never beats undercutting.
   - *Go high ($p_i=10$, for $p_j<10$):* Pays $(100-p_j^2)/2$.
   Going high beats undercutting if and only if $(100-p_j^2)/2>p_j^2/2$, i.e., $p_j<\sqrt{50}=5\sqrt{2}\approx 7.071$. Thus:
   $$\phi(p_j)=\begin{cases}
   \{10\} & \text{if } 0\le p_j\le 5\sqrt{2}\quad (\text{at }p_j=5\sqrt{2}\text{ both }10\text{ and }p_j^-\text{ yield }25),\\[2pt]
   p_j^- & \text{if } 5\sqrt{2}<p_j\le 10\quad (\text{supremum }p_j^2/2\text{ is not attained}).
   \end{cases}$$
2. **No symmetric pure-strategy NE ($p_1=p_2=p$).**
   - If $p\le 5$: each earns $p^2/2\le 12.5$. Deviating up to $10$ yields $(100-p^2)/2\ge 37.5>p^2/2$, strictly profitable.
   - If $5<p\le 10$: each earns $5p-12.5$. Undercutting to $p-\varepsilon$ yields $(p-\varepsilon)^2/2\to p^2/2$, and $p^2/2-(5p-12.5)=\frac12(p-5)^2>0$, so small enough $\varepsilon>0$ is strictly profitable.
3. **No asymmetric pure-strategy NE ($p_j<p_i$).** The low-priced firm $j$ earns $p_j^2/2$. Choosing any $p_j'\in(p_j,p_i)$ keeps $j$ strictly below $i$ and yields $(p_j')^2/2>p_j^2/2$, a strictly profitable deviation. Combined with Part 2, **no pure-strategy NE exists**.
4. **Pure best-response bounds.** From Part 1, every pure supremum response is either $10$ or $p_j^-$ for $p_j>5\sqrt{2}$, so all pure best-response prices lie in $[5\sqrt{2},\,10]\approx[7.071,\,10]$.
5. **Mixed-strategy support bounds.** Seek a symmetric mixed NE with CDF $F$ on $[\underline p,\bar p]$.
   - *No atoms:* No price $p>5$ can carry a point mass (if firm $j$ put mass at $p>5$, firm $i$ could jump from above $p$ to $p-\varepsilon$ for a discrete gain since $p^2/2>5p-12.5$). In particular $F$ is continuous on $[\underline p,\bar p]$.
   - *Upper bound $\bar p=10$:* By Fact (B), whenever a firm is the high-priced firm it wants the highest possible price, so $\bar p=10$.
   - *Lower bound equation:* At $\underline p$, the firm undercuts with probability $1$ and earns constant equilibrium profit $k=\underline p^2/2$. At $10$, it is the high-priced firm with probability $1$ and earns $E\big[\frac{100-X^2}{2}\big]=50-\frac12 E[X^2]$ where $X\sim F$. Equating the two gives
     $$\frac{\underline p^2}{2}=50-\frac{E[X^2]}{2}\quad\Longleftrightarrow\quad E[X^2]=100-\underline p^2.$$
     *(Subtle check: $\underline p$ **cannot** equal the pure-response bound $5\sqrt{2}$; if $\underline p=5\sqrt{2}$, then $E[X^2]=50=\underline p^2$, forcing $X=\underline p$ with probability $1$, contradicting no atoms! Against a mixing rival, prices slightly below $5\sqrt{2}$ survive.)*
6. **Solve for the mixed-strategy CDF $F(p)$.** For $p\in[\underline p,10]$ and rival price $x<p$, verify that $10-x<p$ because $x\ge\underline p>5\implies 10-x<5<\underline p\le p$; thus $\min\{p,10-x\}=10-x$. Expected profit from price $p$ must equal the constant $k$:
   $$\pi(p)=\int_{\underline p}^{p}\left[p(10-x)-\frac{(10-x)^2}{2}\right]dF(x)+\big(1-F(p)\big)\frac{p^2}{2}=k.$$
   Differentiate with respect to $p$. The three $f(p)=F'(p)$ boundary terms combine as $p(10-p)-\frac12(10-p)^2-\frac12 p^2=-2p^2+20p-50=-2(p-5)^2$, leaving
   $$\int_{\underline p}^{p}(10-x)\,dF(x)+p\big(1-F(p)\big)-2(p-5)^2 f(p)=0.$$
   Differentiate a second time: $(10-p)f(p)+\big(1-F(p)\big)-pf(p)-4(p-5)f(p)-2(p-5)^2 f'(p)=0$. Combining the $f(p)$ coefficients gives $10-2p-4(p-5)=-6(p-5)$. Writing the survival function $S(p)=1-F(p)$ (so $S'=-f$, $S''=-f'$) and $t=p-5$ yields the Euler ODE:
   $$2t^2 S''(t)+6t S'(t)+S(t)=0.$$
   Try $S(t)=t^r$: $2r(r-1)+6r+1=2r^2+4r+1=0\implies r=-1\pm\frac{1}{\sqrt{2}}$. Using the boundary condition $S(p=10)=S(t=5)=0$ eliminates one constant and gives, for $\underline p\le p\le 10$,
   $$F(p)=1-C\left[5^{\sqrt{2}}(p-5)^{-1-\frac{1}{\sqrt{2}}}-(p-5)^{-1+\frac{1}{\sqrt{2}}}\right].$$
   The two boundary conditions $F(\underline p)=0$ and the first-derivative identity at $p=\underline p$ ($\underline p=2(\underline p-5)^2 f(\underline p)$) uniquely determine
   $$\underline p\approx 6.602,\qquad C\approx 0.2869.$$

   | $p$ | $6.602$ | $7.0$ | $7.5$ | $8.0$ | $9.0$ | $10.0$ |
   | --- | ---: | ---: | ---: | ---: | ---: | ---: |
   | $F(p)$ | $0$ | $0.378$ | $0.635$ | $0.780$ | $0.929$ | $1$ |

   Check: $E[X^2]\approx 56.41=100-\underline p^2$, and below $\underline p$, $\pi(p)=p^2/2<k$.

![PS3 Q4.1 supremum best-response $\phi(p_j)$ switching at $5\sqrt{2}$ and Q4.6 symmetric mixed-strategy equilibrium CDF $F(p)$ on $[6.602,10]$.](Figures/PS3_Q4_Bertrand.png)

7. **Equilibrium expected profits.** Each firm earns
   $$E[\pi_i]=k=\frac{\underline p^2}{2}\approx\frac{6.602^2}{2}\approx 21.79\ \text{per firm}.$$
   *(Benchmark check: competitive price-taking at $p=5$ yields $12.5$ per firm; joint monopoly at $p=10$ splitting $10$ units yields $37.5$ per firm. Mixed Bertrand pricing lies strictly in between.)*

> **What to write**

**1.** Undercutting approaches profit $p_j^2/2$, while pricing at 10 earns $(100-p_j^2)/2$ for $p_j<10$. Matching above 5 yields $5p_j-12.5<p_j^2/2$. The maximizing price is 10 if $p_j\le5\sqrt2$. Above $5\sqrt2$, no pure maximizer exists and the supremum is approached at $p_j^-$.

**2.** At equal prices $p\le5$, raising price to 10 strictly improves on $p^2/2$. At equal prices $p>5$, a small undercut is profitable since $p^2/2-(5p-12.5)=(p-5)^2/2>0$. No symmetric pure equilibrium exists.

**3.** At unequal prices, the lower-priced firm can raise its price while remaining strictly below its rival and strictly increase profit $p_{\mathrm{low}}^2/2$. No asymmetric pure equilibrium exists.

**4.** Pure supremum-response prices are bounded by $5\sqrt2$ and 10. At the threshold 10 attains the supremum, while undercutting only approaches it.

**5.** The symmetric continuous equilibrium has support $[\underline p,10]$, with $\underline p\approx6.602$. Equating profits at the endpoints gives $k=\underline p^2/2=(100-E[X^2])/2$ for rival price $X$.

**6.** For $p$ in the support, indifference requires
$$
\int_{\underline p}^{p}\left[p(10-x)-(10-x)^2/2\right]\,dF(x)
+\big(1-F(p)\big)p^2/2=k.
$$
Differentiating yields $2t^2 S''+6t S'+S=0$ for $t=p-5$ and $S=1-F$. The conditions $F(\underline p)=0$, $F(10)=1$ and $\underline p=2(\underline p-5)^2F'(\underline p)$ give
$$F(p)=1-C\left[5^{\sqrt2}(p-5)^{-1-1/\sqrt2}-(p-5)^{-1+1/\sqrt2}\right],$$
with $C\approx0.2869$. The CDF is zero below $\underline p$ and one above 10. Prices below support earn $p^2/2<k$.

**7.** Expected profit per firm is $k=\underline p^2/2\approx21.79$.

> **Try it.** With $n=3$, $c=1$, and $P=200-Q$, find each firm’s equilibrium output and the price.
>
> **Answer.** $q^c=200/(3+1+1)=40$, so $Q^c=120$ and $p^c=80$.

## 6. Competition and the first welfare theorem

> What does perfect competition guarantee about efficiency, and what can it tell us about who receives the gains from trade?

**Course references.** Notes 4.7 and 5.1–5.2, 2026 Midterm Question 3 (Parts 3.6a–3.6b / AK 3.6–3.7), December 10 final review notes.

### The market benchmark

A competitive equilibrium combines price-taking optimal decisions with market clearing. Each firm treats $p$ as fixed and chooses output maximizing profit ($p=MC_i$ when positive output is profitable). Each consumer chooses a preferred affordable bundle. Markets clear when total demand equals total supply.

Under market power (Cournot), firm $i$ accounts for the fact that an extra unit depresses price on all its existing units:
$$P(Q)+q_i P'(Q)=C_i'(q_i).$$
Since $P'(Q)<0$, $P(Q)>C_i'(q_i)$: firms restrict output below the competitive level, creating deadweight loss.

### From individual choices to economy-wide efficiency

An allocation is **Pareto efficient** if no feasible reallocation makes someone strictly better off without making anyone else strictly worse off. The **first welfare theorem** says that under continuous and locally nonsatiated preferences, every competitive equilibrium allocation is Pareto efficient.

**Proof idea.** Suppose a feasible reallocation made someone strictly better off and everyone else weakly better off. At equilibrium prices, the strictly better bundle must cost strictly more than that household’s budget (otherwise it would have been chosen). Every weakly better bundle must cost at least its household’s budget (if it cost less, local nonsatiation yields a nearby strictly preferred affordable bundle). Summing over all households implies the proposed allocation costs strictly more than total equilibrium income. Yet feasibility bounds its value by total endowments plus aggregate profit, and equilibrium firms already maximized profits at those prices, so the proposed allocation cannot cost more than total income—a contradiction.

**Equity and limits.** Pareto efficiency guarantees no wasted surplus, **not** fairness. An efficient outcome can be highly unequal. Evaluating equity requires an explicit standard (such as Rawlsian maximin or comparing consumer vs. producer shares). Under convexity assumptions, the **second welfare theorem** says any Pareto-efficient allocation can be supported as a competitive equilibrium after suitable lump-sum wealth transfers. Market power, externalities, public goods, missing markets, adverse selection, and moral hazard break the first welfare theorem when present.

### Worked example: 2026 Midterm Question 3 (Parts 3.6a and 3.6b)

> **Original question**

**3.6** Use the numbers you calculated in 3.5 to compared to the perfect competition outcome to evaluate efficiency and equity in the market.

**3.6** Now suppose that instead of firm’s producing $q^c$, they are instead endowed with $q^c$ and have willingness to sell per unit if weakly less than $2q^c$. How does this change your evaluation of efficiency and equity in the market?

> **Walkthrough**

Recall from Chapter 5 that under $P(Q)=20-Q$ and $C(q_i)=q_i^2$, the Cournot outcome is $q^c=4$, $Q^c=8$, $p^c=12$, with $CS^c=32$, $\pi_i^c=32$, $PS^c=64$, $TS^c=96$, and $DWL=4$.

#### 3.6 (First part): Compare Cournot with perfect competition

Under perfect competition using the same industry supply curve $p=MC_{\text{ind}}=Q$ (sum of $q_i=p/2$ across both firms):
$$20-Q=Q\implies Q^*=10,\qquad p^*=10.$$
At $(Q^*,p^*)=(10,10)$:
$$CS^*=\frac{1}{2}(20-10)(10)=50,\qquad PS^*=\frac{1}{2}(10)(10)=50,\qquad TS^*=100,\qquad DWL^*=0.$$

- **Efficiency evaluation:** Perfect competition is **efficient** ($DWL=0$, eliminating the $4$ units of lost surplus under Cournot) because every unit whose WTP meets or exceeds marginal cost ($P\ge MC$) is produced and traded.
- **Equity evaluation:** Moving from Cournot to competition shifts surplus from firms to buyers: consumers gain $+18$ ($50$ vs. $32$) while producers lose $-14$ ($50$ vs. $64$, or $25$ profit per firm vs. $32$). Competition is more equal between the two sides ($CS^*=PS^*=50$, payoff gap $0$ vs. $32$) and raises the minimum group payoff ($\min\{CS,PS\}$ rises from $32$ to $50$, improving Rawlsian welfare across groups).

#### 3.6 (Second part / Answer Key 3.7): Fixed endowment $q^c=4$ with $WTS\le 2q^c$

Now suppose instead of choosing production, the two firms are each **endowed** with $q^c=4$ units (so total available supply is fixed at $Q=8$), and their willingness to sell per unit is weakly less than $2q^c=8$ (following the upward-sloping curve $WTS(Q)=Q$ up to $Q=8$, then a vertical capacity wall at $Q=8$).

![Midterm Q3.4 sequential marginal-cost curves (left) and Midterm Q3.6(b)/AK 3.7 fixed-endowment capacity-constrained supply clearing at $(8,12)$ with zero DWL (right).](Figures/Midterm_Q3_Outcome_Endowment.png)

- **Market clearing:** At $Q=8$, demand is $P(8)=12>8$, so the market clears at $(Q,p)=(8,12)$ where every endowed unit trades. Surpluses are $CS=32$ and $PS=64$ ($TS=96$).
- **Efficiency evaluation:** **Efficient ($DWL=0$)!** Unlike the production problem, no additional units exist to be made beyond the endowment $Q=8$. Every mutually beneficial exchange between holders with $WTS\le 8$ and buyers with $WTP\ge 12$ occurs, so total surplus $96$ achieves the maximum feasible gains from trade given the endowment.
- **Equity evaluation:** Although distribution matches the Cournot numbers ($CS=32, PS=64$, favoring sellers over buyers relative to competitive production's $50/50$), the source of the asymmetry is initial endowment scarcity rather than strategic withholding.

> **What to write**

**3.6 (first).** Competitive supply is $Q=p$, so $20-Q=Q$ gives $(Q^*,p^*)=(10,10)$. Then $(CS^*,PS^*,TS^*)=(50,50,100)$, compared with $(32,64,96)$ under Cournot. Competition gains 4 in total surplus. Consumers gain 18 and producers lose 14. This redistribution alone gives no ranking without an equity criterion.

**3.6 (second).** There are only $2q^c=8$ units available. The last unit is worth $20-8=12$ to buyers, which exceeds the stated upper bound of 8 on seller willingness to sell. Trading all 8 realizes every feasible gain, so $DWL=0$ relative to this endowment. The gap between 8 and the old competitive quantity of 10 was a production opportunity in the earlier model. The split of surplus in the endowment case depends on the trading price and seller valuations.

> **Try it.** If an equilibrium is Pareto efficient, must it be equitable?
>
> **Answer.** No. Pareto efficiency rules out a feasible Pareto improvement, but does not compare how evenly the resulting benefits are distributed.

## 7. Repeated games and collusion

> When can the prospect of future cooperation make firms keep a cartel agreement today?

**Course references.** Notes Chapter 6, Problem Set 4 Section 2 (1.a–1.b), December 10 final review notes.

### Compare today’s gain with tomorrow’s loss

A repeated game plays the same stage game in periods $t=0,1,2,\ldots$. With perfect monitoring, players observe past action profiles $h_t=(a_0,\ldots,a_{t-1})$, and a strategy maps every history to today’s action. Discounted total payoff is $\sum_{t=0}^{\infty}\beta^t u_i(a_t)$ with discount factor $\beta\in(0,1)$ (so a constant stream $x$ has present value $x/(1-\beta)$).

A **grim-trigger strategy** cooperates as long as everyone has cooperated, and reverts permanently to the one-shot stage-game Nash equilibrium after any deviation. Let $\pi_C$ be per-period collusive profit, $\pi_D$ single-period deviation profit, and $\pi_N$ per-period Nash punishment profit. By the **one-shot deviation principle**, grim trigger is a subgame-perfect Nash equilibrium (credible because permanent Nash play is a best response in every punishment subgame) if and only if:
$$\frac{\pi_C}{1-\beta}\ge\pi_D+\frac{\beta\pi_N}{1-\beta}\quad\Longleftrightarrow\quad \beta\ge\beta^*=\frac{\pi_D-\pi_C}{\pi_D-\pi_N}.$$
Equivalently, immediate cheating gain $\pi_D-\pi_C$ must not exceed discounted future punishment loss $\frac{\beta}{1-\beta}(\pi_C-\pi_N)$.

### Worked example: Problem Set 4, Part 2 — repeated Cournot collusion

> **Original question**

**2 Incentives and Collusion**

Suppose that their are $n$ firms in a Cournot oligopoly. The firms choose quantities in a infinitely repeated game. Each period the inverse demand is $P(Q)=20-Q$. Each firm has a constant marginal cost of 2. All firms share a common discount factor of $0<\beta<1$.

**1.a** Suppose that $n=2$, find the critical discount facor for collusion at the monopoly price. (Assume punishment for defection is done by way of infinite reversion to the 1- shot Cournot Nash equilibrium play each period.)

**1.b** Find the critical discount factor for collusion at the monopoly price as a function of $n$. (Assume punishment for defection is done by way of infinite reversion to the 1- shot Cournot Nash equilibrium play each period.)

> **Walkthrough**

**Setup.** $n$ firms play infinitely repeated Cournot with $P(Q)=20-Q$, constant marginal cost $MC=2$, common discount factor $\beta\in(0,1)$, target monopoly price, and grim-trigger reversion to one-shot Cournot Nash play.

First compute the single-period monopoly benchmark and general best response:

- *Monopoly:* $\Pi^M=(P-2)Q=(18-Q)Q\implies 18-2Q=0\implies Q^M=9$, $P^M=11$, $\Pi^M=81$.
- *Best response:* Given rivals’ output $Q_{-i}$, firm $i$ maximizes $(18-Q_{-i}-q_i)q_i$, giving FOC $18-Q_{-i}-2q_i=0\implies q_i=\frac{18-Q_{-i}}{2}$. Notice that at any optimal choice $q_i$, the margin $18-Q_{-i}-q_i$ equals $q_i$, so profit is simply $\pi_i=q_i^2$.

#### 1.a Duopoly ($n=2$)

1. **Cooperate ($\pi_C$):** Split $Q^M=9$ equally, so $q_C=9/2$ and $\pi_C=(11-2)(9/2)=81/2=40.5$.
2. **Deviate ($\pi_D$):** Holding rival at $q_C=9/2$, $q_D=\frac{18-9/2}{2}=27/4$, so $\pi_D=(27/4)^2=729/16=45.5625$.
3. **Punish ($\pi_N$):** In one-shot Cournot, $q_N=\frac{18-q_N}{2}\implies 3q_N=18\implies q_N=6$ ($P^N=8$), so $\pi_N=6^2=36$. (Punishment is credible because $(6,6)$ is the stage-game NE.)
4. **Critical discount factor:**
   $$\beta^*=\frac{\pi_D-\pi_C}{\pi_D-\pi_N}=\frac{\frac{729}{16}-\frac{81}{2}}{\frac{729}{16}-36}=\frac{81/16}{153/16}=\frac{9}{17}\approx 0.5294.$$
   Collusion at the monopoly price is an SPNE iff $\beta\ge 9/17$. *(Check at $\beta=0.6$: staying pays $40.5/0.4=101.25$ vs. deviating $45.5625+0.6(36)/0.4=99.5625$.)*

#### 1.b General $n$-firm oligopoly ($n\ge 2$)

1. **Cooperate:** $q_C=\frac{9}{n}$, so $\pi_C=\frac{81}{n}$.
2. **Deviate:** Rivals produce $Q_{-i}=\frac{9(n-1)}{n}$, so $q_D=\frac{18-9(n-1)/n}{2}=\frac{9(n+1)}{2n}$ and $\pi_D=q_D^2=\frac{81(n+1)^2}{4n^2}$.
3. **Punish:** In symmetric Cournot NE, $Q_{-i}=(n-1)q_N$, so $q_N=\frac{18-(n-1)q_N}{2}\implies (n+1)q_N=18\implies q_N=\frac{18}{n+1}$ and $\pi_N=q_N^2=\frac{324}{(n+1)^2}$.
4. **Substitute and cancel $(n-1)^2$:**
   $$\pi_D-\pi_C=\frac{81}{4n^2}\big[(n+1)^2-4n\big]=\frac{81(n-1)^2}{4n^2},$$
   $$\pi_D-\pi_N=\frac{81}{4n^2(n+1)^2}\big[(n+1)^4-16n^2\big]=\frac{81}{4n^2(n+1)^2}\big((n+1)^2-4n\big)\big((n+1)^2+4n\big).$$
   Factoring out $\frac{81(n-1)^2}{4n^2}$ for $n\ge 2$ yields
   $$\beta^*(n)=\frac{(n+1)^2}{(n+1)^2+4n}=\frac{(n+1)^2}{n^2+6n+1}.$$
   Check $n=2$: $\frac{9}{4+12+1}=\frac{9}{17}$. As $n$ grows, each firm’s cartel quota shrinks while temptation grows, so $\beta^*(n)$ increases toward $1$ and collusion becomes harder to sustain.

> **What to write**

**1.a Duopoly.** The cartel maximizes $(18-Q)Q$, so $Q^M=9$, $P^M=11$, and each firm’s equal quota is $9/2$. Thus $\pi_C=(11-2)(9/2)=81/2$.

Given the rival’s quota, the best response is $q_i=(18-q_j)/2$, so the deviation output is $q_D=(18-9/2)/2=27/4$ and $\pi_D=q_D^2=729/16$. In the one-shot Cournot equilibrium $q_N=(18-q_N)/2$, giving $q_N=6$ and $\pi_N=36$. Compare the streams:
$$\frac{\pi_C}{1-\beta}\ge\pi_D+\frac{\beta\pi_N}{1-\beta}\quad\Longleftrightarrow\quad \beta\ge\frac{\pi_D-\pi_C}{\pi_D-\pi_N}=\frac9{17}.$$

**1.b General $n\ge2$.** Each firm’s cartel quota is $q_C=9/n$, so $\pi_C=81/n$. A deviator best responds to rivals’ quota $9(n-1)/n$, giving $q_D=9(n+1)/(2n)$ and $\pi_D=81(n+1)^2/(4n^2)$. In punishment, symmetry and the Cournot best response give $q_N=18/(n+1)$ and $\pi_N=324/(n+1)^2$. Substituting in the same condition and canceling $(n-1)^2$ gives
$$\beta^*(n)=\frac{(n+1)^2}{n^2+6n+1}.$$
Collusion is sustainable for $\beta\ge\beta^*(n)$. For $n=2$ this gives $9/17$. The punishment is credible because every firm is best responding in the one-shot Cournot Nash equilibrium.

### Finite repetition, Bertrand collusion, and entry

With a known finite horizon $T$, backward induction unravels cooperation in the Prisoner’s Dilemma: in period $T$ no future punishment exists, so everyone plays the stage NE; knowing $T$ is fixed, period $T-1$ unravels too, leaving one-shot Nash play in every period. Infinite repetition avoids unraveling because every period has a future.

In repeated Bertrand pricing (splitting demand at the monopoly price vs. undercutting for the entire market followed by zero-profit Nash pricing), the same formula $\beta\ge\frac{\pi_D-\pi_C}{\pi_D-\pi_N}$ yields $\beta\ge 1/2$ for two symmetric firms. The **folk theorem with Nash reversion** (Theorem 6.9) states that in a finite stage game with perfect monitoring, a pure Nash punishment, and a public random draw, sufficiently patient players ($\beta$ close to $1$) can sustain any feasible average payoff vector strictly Pareto-dominating the punishment payoffs. Chapter 6 also notes **external stability (entry)**: even an internally stable cartel attracts new entrants whenever post-entry Cournot profits exceed the entry cost.

> **Try it.** In the two-firm PS4 example, what happens at $\beta=0.5$?
>
> **Answer.** Since $0.5<9/17\approx 0.529$, the deviation is profitable, so grim-trigger collusion is not an equilibrium.

## 8. Incomplete information and Bayesian games

> How do you solve a game when one player knows something the other player cannot see?

**Course references.** Course notes Chapter 7 (7.2–7.4), Problem Set 4 Section 4 (2.11–2.14), December 10 final review notes.

### Start with the information problem

Incomplete information means at least one player does not know some payoff-relevant fact—another player’s **type**—when choosing an action. The **prior** $\rho$ gives the probability distribution over type profiles before private information is revealed. A **strategy** is a complete contingent plan mapping each of a player’s own types to an action.

#### The market for lemons

Suppose a used car is high quality with probability $1/2$ and low quality with probability $1/2$. A buyer values a high-quality car at $10{,}000$ and a low-quality car at $4{,}000$. Sellers value their own high-quality car at $8{,}000$ and their low-quality car at $3{,}000$. Sellers know quality; buyers do not.

1. Under full information, both qualities trade ($[8{,}000,10{,}000]$ and $[3{,}000,4{,}000]$).
2. If buyers believe both qualities remain in the pool equally, expected value is $0.5(10{,}000)+0.5(4{,}000)=7{,}000$.
3. Buyers offer at most $7{,}000$, which high-quality sellers reject ($7{,}000<8{,}000$).
4. High-quality cars exit; only low-quality cars remain and trade at prices in $[3{,}000,4{,}000]$. This is **adverse selection**: hidden types drive high-value trades out of the market.

### Worked example: Problem Set 4, Part 4 — Bayesian game (2.11–2.14)

> **Original question**

**4 Incomplete Information**

**2.11** Define formally a Bayesian game and the concept of Bayesian Nash Equilibrium.

Consider a the *simultaneous* move game. There are two players 1 and 2, where $i$ is used to refer to the arbitrary player. Each player $i$ has two possible actions $h_i$ and $t_i$. Player 1 has the same payoffs:

$$
\begin{aligned}
\pi_1(h_1,h_2)&=\pi_1(t_1,t_2)=4\\
\pi_1(t_1,h_2)&=\pi_1(h_1,t_2)=1
\end{aligned}
$$

. Player 1 has incomplete information about player 2’s type $\theta_2\in\{1,2\}$. The probability that player 2 is type 1 is denoted by $\mu\in[0,1]$, while the probability of type 2 is $1-\mu$. The type based payoff of player 2 are

$$
\begin{aligned}
\pi_2(h_1,h_2,1)&=0 & \pi_2(h_1,h_2,2)&=2\\
\pi_2(t_1,t_2,1)&=0 & \pi_2(t_1,t_2,2)&=2\\
\pi_2(t_1,h_2,1)&=2 & \pi_2(t_1,h_2,2)&=0\\
\pi_2(h_1,t_2,1)&=2 & \pi_2(h_1,t_2,2)&=0
\end{aligned}
$$

**2.12** Draw the game tree for this game.

**2.13** Find the set of strategies and write the Normal form of this game.

**2.14** Solve for the Nash equilibrium of the normal form for all $\mu\in[0,1]$,

> **Walkthrough**

#### 2.11 Formal definitions (Bayesian game and Bayesian Nash equilibrium)

A finite **Bayesian game** is a tuple $G=(N,\{A_i\}_{i\in N},\{\Theta_i\}_{i\in N},\rho,\{u_i\}_{i\in N})$ consisting of:

- Players $N$;
- Action sets $A_i$ and privately observed type sets $\Theta_i$, with type profile $\theta\in\Theta=\prod_j\Theta_j$;
- A common prior probability distribution $\rho$ on $\Theta$;
- Payoff functions $u_i:\big(\prod_j A_j\big)\times\Theta\to\mathbb{R}$.

A **pure strategy** for player $i$ is a mapping $s_i:\Theta_i\to A_i$ specifying an action for every possible own type (with $r$ actions and $k$ types, $|S_i|=r^k$). An **ex ante payoff** takes expectations over $\Theta$ before types are drawn; an **interim payoff** conditions on player $i$’s realized type $\theta_i$.

A strategy profile $s^*$ is a **Bayesian Nash equilibrium (BNE)** if for every player $i$ and every positive-probability type $\theta_i$, $s_i^*(\theta_i)$ maximizes conditional expected utility given $\rho(\theta_{-i}\mid\theta_i)$ and rivals’ type-contingent strategies:
$$s_i^*(\theta_i)\in\arg\max_{a_i\in A_i}\sum_{\theta_{-i}}\rho(\theta_{-i}\mid\theta_i)\,u_i\big(a_i,s_{-i}^*(\theta_{-i});\theta\big),$$
where mixed strategies randomize over maximizing actions and average over opponents’ mixing as well. Equivalently, Nash equilibrium of the **ex ante normal form** coincides with BNE whenever every type has positive probability.

#### 2.12 Game tree (PS4 setup)

**Setup.** Nature draws Player 2’s type $\theta_2\in\{1,2\}$, with $\Pr(\theta_2=1)=\mu\in[0,1]$ and $\Pr(\theta_2=2)=1-\mu$. Player 1 does not observe $\theta_2$ (one two-node information set); Player 2 observes $\theta_2$ but not Player 1’s simultaneous action (one information set per type). Actions are $\{h_1,t_1\}$ and $\{h_2,t_2\}$, with payoffs ordered $(u_1,u_2)$:

- Player 1 gets $4$ when actions match ($h_1h_2, t_1t_2$) and $1$ when they mismatch.
- Type $\theta_2=1$ gets $2$ on a mismatch and $0$ on a match; type $\theta_2=2$ gets $2$ on a match and $0$ on a mismatch.

![PS4 Q2.12 extensive-form Bayesian game tree showing Nature’s draw, Player 1’s single information set, and Player 2’s two type information sets.](Figures/PS4_Bayesian_Tree.png)

#### 2.13 Strategy sets and ex ante normal form

- **Strategies:** $S_1=\{h_1,t_1\}$. Player 2 has 2 types and 2 actions, so $S_2=\{HH,HT,TH,TT\}$ (first letter = action if $\theta_2=1$, second letter = action if $\theta_2=2$).
- **Ex ante normal form:** Weight realized payoffs by $\mu$ (type 1) and $1-\mu$ (type 2). For example, $(h_1,HT)$ yields $(4,0)$ under $\theta_2=1$ and $(1,0)$ under $\theta_2=2$, giving $(4\mu+1(1-\mu),\,0)=(1+3\mu,\,0)$; $(h_1,HH)$ yields $(4,0)$ and $(4,2)$, giving $(4,\,2(1-\mu))$.

| P1 / P2 | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | $(4,\ 2(1-\mu))$ | $(1+3\mu,\ 0)$ | $(4-3\mu,\ 2)$ | $(1,\ 2\mu)$ |
| $t_1$ | $(1,\ 2\mu)$ | $(4-3\mu,\ 2)$ | $(1+3\mu,\ 0)$ | $(4,\ 2(1-\mu))$ |

#### 2.14 Solve for all Nash equilibria for all $\mu\in[0,1]$

Let $x=\Pr(h_1)$, $y=\Pr(h_2\mid\theta_2=1)$, and $z=\Pr(h_2\mid\theta_2=2)$.

1. **Player 2’s type-by-type best responses:**
   - Type 1 wants to mismatch: $E[u_2(h_2)\mid\theta_2=1]=2(1-x)$ and $E[u_2(t_2)\mid\theta_2=1]=2x$, difference $2(1-2x)$. So $y=1$ if $x<1/2$, $y=0$ if $x>1/2$, any $y\in[0,1]$ if $x=1/2$.
   - Type 2 wants to match: $E[u_2(h_2)\mid\theta_2=2]=2x$ and $E[u_2(t_2)\mid\theta_2=2]=2(1-x)$, difference $2(2x-1)$. So $z=0$ if $x<1/2$, $z=1$ if $x>1/2$, any $z\in[0,1]$ if $x=1/2$.
   For $0<\mu<1$, Player 2 plays $HT$ when $x<1/2$, $TH$ when $x>1/2$, and any contingent mix when $x=1/2$.
2. **Player 1’s best response:** Let $r=\Pr(h_2)=\mu y+(1-\mu)z$ be the unconditional probability of facing $h_2$. Then $E[u_1(h_1)]=4r+1(1-r)=1+3r$ and $E[u_1(t_1)]=1r+4(1-r)=4-3r$, difference $3(2r-1)$. So $x=1$ if $r>1/2$, $x=0$ if $r<1/2$, any $x\in[0,1]$ if $r=1/2$.
3. **Example “dots” check on the ex ante matrix at $\mu=1/4$ (Dec 10 review sheet):**

   | P1 / P2 | $HH$ | $HT$ | $TH$ | $TT$ |
   | --- | --- | --- | --- | --- |
   | $h_1$ | (**4**, 1.5) | (1.75, 0) | (**3.25**, **2**) | (1, 0.5) |
   | $t_1$ | (1, 0.5) | (**3.25**, **2**) | (1.75, 0) | (**4**, 1.5) |

   Bold best-response marks meet at **$(h_1,TH)$** and **$(t_1,HT)$**, plus mixed equilibria with $x=1/2$ and $r=\frac14 y+\frac34 z=\frac12$ (e.g. $y=z=1/2$).
4. **All equilibria across $\mu\in[0,1]$:**
   - When $x<1/2$ ($0<\mu<1$), P2 uses $HT$ so $r=\mu$. This sustains $x=0$ when $\mu<1/2$, any $x<1/2$ when $\mu=1/2$, and fails when $\mu>1/2$.
   - When $x>1/2$ ($0<\mu<1$), P2 uses $TH$ so $r=1-\mu$. This sustains $x=1$ when $\mu<1/2$, any $x>1/2$ when $\mu=1/2$, and fails when $\mu>1/2$.
   - When $x=1/2$, P2 is indifferent and P1 requires $r=1/2$.
   - Boundary cases $\mu=0$ or $\mu=1$ leave the zero-probability type unconstrained.

| Prior $\mu$ | All Nash / Bayesian Nash equilibria |
| --- | ----------- |
| $\mu=0$ | $(x,z)=(0,0),\ (1,1),\ (1/2,1/2)$, with $y\in[0,1]$ arbitrary |
| $0<\mu<1/2$ | Pure $(t_1,HT)$ and $(h_1,TH)$, plus mixed $x=1/2$ with $\mu y+(1-\mu)z=1/2$ |
| $\mu=1/2$ | $HT$ ($y=1,z=0$) for $x<1/2$; $TH$ ($y=0,z=1$) for $x>1/2$; $y+z=1$ for $x=1/2$ |
| $1/2<\mu<1$ | Only mixed equilibria: $x=1/2$ with $\mu y+(1-\mu)z=1/2$ |
| $\mu=1$ | $(x,y)=(1/2,1/2)$, with $z\in[0,1]$ arbitrary |

*(When $x=1/2$, any probability distribution over $\{HH,HT,TH,TT\}$ inducing marginals $(y,z)$ with $r=1/2$—for instance $50/50$ over $HH$ and $TT$ giving $y=z=1/2$—works.)*

> **What to write**

**2.11 Definitions.** A Bayesian game specifies players $N$, actions $A_i$, types $\Theta_i$, a common prior $\rho$ over type profiles, and payoffs $u_i(a;\theta)$. A pure strategy maps each own type to an action. A Bayesian Nash equilibrium requires every positive-probability type to choose an action maximizing its interim expected payoff, given its beliefs and the other players’ type-contingent strategies.

**2.12 Game tree.** Nature first draws Player 2’s type, type 1 with probability $\mu$ and type 2 with probability $1-\mu$. At each type branch Player 1 chooses $h_1$ or $t_1$, without observing the type. Player 2 then chooses $h_2$ or $t_2$ at the simultaneous move. Connect Player 1’s nodes across types in a single information set. For each of Player 2’s types, connect its nodes across Player 1’s actions in one type-specific information set. Terminal payoff pairs in order $(u_1,u_2)$ are shown below.

| Type | $(h_1,h_2)$ | $(h_1,t_2)$ | $(t_1,h_2)$ | $(t_1,t_2)$ |
| --- | ---: | ---: | ---: | ---: |
| 1 | $(4,0)$ | $(1,2)$ | $(1,2)$ | $(4,0)$ |
| 2 | $(4,2)$ | $(1,0)$ | $(1,0)$ | $(4,2)$ |

**2.13 Strategies and ex ante normal form.** Player 1 has $S_1=\{h_1,t_1\}$. Player 2 has a complete contingent plan for the two types, so $S_2=\{HH,HT,TH,TT\}$, with the first letter for type 1 and second for type 2. Weight payoffs by the prior before anyone knows the draw:

| $S_1$ / $S_2$ | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | ---: | ---: | ---: | ---: |
| $h_1$ | $(4,2(1-\mu))$ | $(1+3\mu,0)$ | $(4-3\mu,2)$ | $(1,2\mu)$ |
| $t_1$ | $(1,2\mu)$ | $(4-3\mu,2)$ | $(1+3\mu,0)$ | $(4,2(1-\mu))$ |

For example, $(h_1,HT)$ yields $(4,0)$ in type 1 and $(1,0)$ in type 2, so its ex ante payoff is $(4\mu+1(1-\mu),0)=(1+3\mu,0)$.

**2.14 All equilibria.** Let $x=\Pr(h_1)$, $y=\Pr(h_2\mid\theta_2=1)$ and $z=\Pr(h_2\mid\theta_2=2)$. Write $r=\mu y+(1-\mu)z$ for the unconditional probability Player 1 faces $h_2$. The payoff differences are
$$u_1(h_1)-u_1(t_1)=3(2r-1),\qquad u_2(h_2\mid1)-u_2(t_2\mid1)=2(1-2x),\qquad u_2(h_2\mid2)-u_2(t_2\mid2)=2(2x-1).$$
Therefore Player 2 uses $HT$ if $x<1/2$, $TH$ if $x>1/2$, and each type can mix if $x=1/2$. Player 1 chooses $h_1$ if $r>1/2$, $t_1$ if $r<1/2$, and may mix if $r=1/2$. Combining these best responses gives:

| Prior | All equilibria |
| --- | --- |
| $\mu=0$ | $(x,z)=(0,0),(1,1),(1/2,1/2)$, with $y$ arbitrary |
| $0<\mu<1/2$ | $(t_1,HT)$, $(h_1,TH)$, and any $x=1/2$ with $r=1/2$ |
| $\mu=1/2$ | $HT$ for $x<1/2$, $TH$ for $x>1/2$, and $y+z=1$ at $x=1/2$ |
| $1/2<\mu<1$ | Any $x=1/2$ and $r=1/2$ |
| $\mu=1$ | $(x,y)=(1/2,1/2)$, with $z$ arbitrary |

At boundary priors the zero-probability type’s action is unrestricted. For every prior, $x=y=z=1/2$ gives an equilibrium. At $\mu=1/2$ there are also equilibria with $0<x<1$ and $x\ne1/2$ in which Player 2 uses one pure plan, as the table shows.

### Two shorter examples from the notes

**Private preferences in the Prisoner’s Dilemma (7.3).** The selfish type strictly prefers $F$ regardless of the opponent’s action. The social type strictly prefers $Q$. With both types present, this gives the unique equilibrium plan $FQ$ for each player.

**Coordination (7.4.6).** Each player prefers matching on $A$ as type $a$ and on $B$ as type $b$. A match on the preferred action pays 2, a match on the other action pays 1, and a mismatch pays 0. Let $\lambda$ be the independent probability of type $a$. If the other player follows “play your type,” they play $A$ with probability $\lambda$. Type $a$ compares $2\lambda$ from $A$ with $1-\lambda$ from $B$ ($\lambda\ge 1/3$). Type $b$ compares $2(1-\lambda)$ from $B$ with $\lambda$ from $A$ ($\lambda\le 2/3$). Both hold for $1/3\le\lambda\le 2/3$.

### Signaling and hidden action

**Signaling** occurs when an informed player takes an observable action that may reveal their type (e.g., education that is cheaper for high ability). In a **separating equilibrium**, types choose distinct signals and are inferred; in a **pooling equilibrium**, types choose the same signal. **Moral hazard** concerns a hidden action taken after a contract is signed (Chapter 9). Remember: **adverse selection** = hidden types; **moral hazard** = hidden actions.

> **Try it.** In the PS4 game, let $\mu=3/4$. Can $x=0$ be an equilibrium?
>
> **Answer.** If $x=0$, player 2 uses $HT$, so $r=\mu=3/4$. Player 1 prefers matching with $h_1$ because $r>1/2$. Thus $x=0$ fails the best-response check.

## 9. Mechanism design

> How can an outcome be designed so that people want to reveal private information honestly?

**Course references.** Course notes Chapter 8 (8.4–8.9), December 10 final review notes.

### Build the language of a mechanism

A **mechanism** specifies message sets $M_i$ and an outcome rule $g$, written $M=((M_i),g)$. A **direct mechanism** asks each participant to report a type directly ($M_i=\Theta_i$).

- **BIC (Bayesian incentive compatible):** truth telling maximizes expected payoff for every type given beliefs and truthful reporting by others.
- **DSIC (dominant strategy incentive compatible):** truth telling is optimal for every type against **every** possible report profile of others. DSIC implies BIC.
- **Individual rationality (IR):** participation beats the outside option—**ex ante** (before learning type), **interim** (given own type), or **ex post** (for every realized type profile).

The **revelation principle** says that if an outcome rule can be implemented as a pure-strategy BNE in *some* mechanism $((M_i),g)$, there exists a **direct BIC mechanism** $(( \Theta_i ),g_D)$ implementing the same outcome under truthful reports. Construction: define $g_D(\hat\theta)=g(\sigma^*(\hat\theta))$, where $\sigma^*$ is the original equilibrium mapping. A false report $\hat\theta_i\neq\theta_i$ simply sends the message $\sigma_i^*(\hat\theta_i)$ that type $\hat\theta_i$ sent in the original game, which cannot beat $\sigma_i^*(\theta_i)$ because $\sigma^*$ was already an equilibrium. (The dominant-strategy version yields a direct DSIC mechanism.)

For finite types with quasilinear utility $uq-t$, DSIC imposes **monotonicity** ($q_k\le q_{k+1}$ whenever $u_k<u_{k+1}$) and adjacent transfer bounds, which together are necessary and sufficient:
$$u_k(q_{k+1}-q_k)\le t_{k+1}-t_k\le u_{k+1}(q_{k+1}-q_k).$$

### Worked example: hidden-value monopoly screening

A seller’s marginal cost is $c=2$. One buyer has value $u_L=3$ or $u_H=6$ with equal probability. With observable value, the seller charges full value and expects $\frac12(3-2)+\frac12(6-2)=2.5$.

With hidden value, the best direct BIC + IR mechanism achieves the same expected profit as the best posted price: price $3$ sells to both for profit $1$, while price $6$ sells only to $H$ for expected profit $\frac12(4)=2$. With general high-type probability $\lambda$, price $6$ beats price $3$ iff $4\lambda>1$, i.e. $\lambda>1/4$.

### Worked example: moral hazard wages

An employer wants high effort $H$ (cost $1$) over low effort $L$ (cost $0$); outside option pays $0$. Output is $8$ with probability $3/4$ under $H$ and $1/4$ under $L$, else $0$. Under limited liability ($w_8,w_0\ge 0$):

1. **Incentive constraint:** Extra expected wage from $H$ over $L$ is $\big(\frac34-\frac14\big)w_8+\big(\frac14-\frac34\big)w_0=\frac12(w_8-w_0)\ge 1\implies w_8-w_0\ge 2$.
2. **Cheapest feasible wages:** Set $w_0=0$ and $w_8=2$. Expected wage is $\frac34(2)=1.5$; worker utility is $1.5-1=0.5\ge 0$ (IR holds, and tie-breaking favors $H$ over $L$’s $\frac14(2)=0.5$).
3. **Compare profits:** Expected output is $\frac34(8)=6$, so profit is $6-1.5=4.5$ vs. $6-1=5$ when effort is observable. Hidden effort costs the employer $0.5$ in incentive rent.

### A dominant strategy in a second-price auction

In a sealed-bid second-price auction, bidding your true value $v$ is **weakly dominant**. Against highest rival bid $b$: if $b<v$, bidding $v$ wins $v-b>0$ (bidding below $v$ risks losing a profitable win); if $b>v$, bidding $v$ loses for $0$ (bidding above $v$ risks overpaying for $v-b<0$); if $b=v$, winning and losing both pay $0$.

### Bilateral trade and feasibility limits

In Notes 8.9, a buyer values one unit at $u\in\{2,4\}$ and a seller has cost $c\in\{1,3\}$. Let $t(u,c)$ be buyer payment and $r(u,c)$ seller receipt. Efficiency requires trade whenever $u>c$; no deficit requires $t(u,c)\ge r(u,c)$ everywhere.

1. At $(2,1)$, trade occurs so buyer IR needs $t(2,1)\le 2$. At $(4,1)$, buyer DSIC prevents pretending to be $2$, forcing $t(4,1)\le t(2,1)\le 2$.
2. At $(4,3)$, trade occurs so seller IR needs $r(4,3)\ge 3$. At $(4,1)$, seller DSIC prevents pretending to be $3$, forcing $r(4,1)\ge r(4,3)\ge 3$.
3. At $(4,1)$, $t(4,1)\le 2<3\le r(4,1)$ violates no deficit. **Efficiency, DSIC, ex post IR, and no deficit cannot all hold simultaneously.**

> **Try it.** In the moral-hazard example, what minimum difference between the high-output and low-output wages makes high effort worthwhile?
>
> **Answer.** $w_8-w_0=2$ at the least-cost contract, because $\frac12(w_8-w_0)=1$.

## 10. Price discrimination and two-part tariffs

> How should a seller set a fee, a per-unit price, and a quantity cap when buyers have different values?

**Course references.** Problem Set 4 Section 3 (1.a–1.d), December 10 final review notes.

### Translate the demand into buyer surplus

There are $40$ low-value buyers with demand $D_L(p)=10-p$ ($a_L=10$) and $20$ high-value buyers with demand $D_H(p)=14-p$ ($a_H=14$). Marginal cost is $MC=4$. A two-part tariff is $(A,p,\bar q)$: lump-sum fee $A$, per-unit price $p$, and maximum quantity cap $\bar q$.

Integrating inverse demand $a_i-x$ gives total willingness to pay $V_i(x)=a_i x-x^2/2$. Track three quantities:

| Amount | Formula | What it measures |
| --- | --- | --- |
| Buyer utility | $U_i=V_i(x)-px-A$ | Net surplus after unit payments and entry fee |
| Seller profit per buyer | $A+(p-4)x=W_i(x)-U_i$ | Fee plus markup on each unit sold |
| Total gains from trade | $W_i(x)=V_i(x)-4x=(a_i-4)x-x^2/2$ | Buyer utility plus seller profit |

Under tariff $(A,p,\bar q)$, type $i$ chooses $x_i=\min\{\bar q,\max\{a_i-p,0\}\}$, or declines for utility $0$. Use weak participation and incentive constraints (ties resolved in favor of intended purchases).

### Worked examples: Problem Set 4, Part 3 — two-part tariffs

> **Original question**

**3 Price Discrimination**

Suppose that their are two consumer types: type one has demand $D_1(p)=10-p$, type 2 has demand $D_2(p)=14-p$. There are 40 consumers of type 1 and 20 of type 2. The marginal cost of the monopoly seller is 4. *(The contracts should include A: lump sum cost, p: per-unit charge, and q: a quantity limit.)*

**1.a** Find the best two part tariff(s) for the case of $1^{st}$ degree discrimination.

**1.b** Find the optimal pooling two part tariff.

**1.c** Find the best two part tariff(s) for the case of $2^{nd}$ degree discrimination.

**1.d** Suppose the monopolist cannot differentiate consumers by appearance, but can pay a cost of $f$ and get this information. What is the critical $f$ for which the firm will buy the information?

> **Walkthrough**

#### 1.a First-degree discrimination (types observable)

Maximize total gains $W_i(x)$ by setting price equal to marginal cost ($p=4$, so $x_L=6$ and $x_H=10$), capping at those efficient quantities, and setting the lump-sum fee equal to full surplus $A_i=W_i(x_i)$:
$$W_L(6)=6(6)-\frac{6^2}{2}=18,\qquad W_H(10)=10(10)-\frac{10^2}{2}=50.$$
$$\text{Optimal tariffs: }(18,\,4,\,6)\text{ for }L,\quad (50,\,4,\,10)\text{ for }H,\qquad \Pi_{\text{first}}=40(18)+20(50)=1720.$$

#### 1.b Optimal pooling two-part tariff (one contract for both types)

Check every pricing/cap regime:

- *Common purchase ($x_L=x_H=x$):* Low type’s participation limits total payment to $W_L(x)\le W_L(6)=18$, yielding at most $60(18)=1080$.
- *Below marginal cost ($p<4$):* If $H$ buys more than $L$, extra units lose money; tightening $\bar q$ to $x_L$ removes that loss while preserving $L$’s utility and $H$’s willingness to buy.
- *Serve only high types ($L$ declines or buys $0$):* Profit is at most $20W_H(10)=1000$.
- *Interior markup ($4\le p\le 10$ with cap covering both demands):* Let $x=10-p\in[0,6]$ be $L$’s uncapped demand; $H$ buys $x+4$. Raising $\bar q$ up to $x+4$ weakly raises profit because $p\ge 4$. Binding $L$’s participation sets the fee to $L$’s gross consumer surplus:
  $$A=V_L(x)-px=10x-\frac{x^2}{2}-(10-x)x=\frac{x^2}{2}.$$
  Collecting $A$ from all $60$ buyers and unit margin $p-4=6-x$ on $40x+20(x+4)=60x+80$ total units gives
  $$\Pi(x)=60\left(\frac{x^2}{2}\right)+(6-x)(60x+80)=480+280x-30x^2.$$
  Setting $\Pi'(x)=280-60x=0$ yields $x=14/3\in[0,6]$, hence $p=10-14/3=16/3$, $\bar q=x+4=26/3$ (any cap $\ge 26/3$ implements the same allocation), and $A=\frac12(14/3)^2=98/9$:
  $$\text{Optimal pooling tariff: }\left(\frac{98}{9},\,\frac{16}{3},\,\frac{26}{3}\right),\qquad \Pi_{\text{pool}}=\Pi(14/3)=\frac{3400}{3}\approx 1133.33.$$
  Check: $1133.33>\max\{1080,1000\}$, $U_L=0$, and $U_H=\frac12(26/3)^2-98/9=80/3>0$.

#### 1.c Second-degree discrimination (menu of tariffs, types hidden)

1. **Profit upper bound via information rent:** Let $x_L,x_H$ and $U_L,U_H$ be the resulting quantities and utilities under any feasible menu. Type $H$ could take $L$’s tariff and buy $x_L$, obtaining at least $U_L+\big(V_H(x_L)-V_L(x_L)\big)=U_L+4x_L$. Thus IC and IR require $U_L\ge 0$ and $U_H\ge U_L+4x_L$, giving $U_L=0$ and $U_H=4x_L$ (information rent) at the bound:
   $$\Pi\le 40W_L(x_L)+20W_H(x_H)-80x_L=40\left(4x_L-\frac{x_L^2}{2}\right)+20\left(10x_H-\frac{x_H^2}{2}\right).$$
2. **Choose optimal quantities:** Maximizing separately gives $4-x_L=0\implies x_L=4$ and $10-x_H=0\implies x_H=10$. Type $L$’s quantity is distorted downward from $6$ to $4$ because each extra unit for $L$ raises the information rent owed to every $H$ by $4$. Type $H$ remains at its efficient $10$ (“no distortion at the top”).
3. **Implement and verify the menu:** Set $p=4$ on both tariffs, cap at $\bar q_L=4$ and $\bar q_H=10$, and set $A_L=W_L(4)=24-8=16$ and $A_H=W_H(10)-4(4)=50-16=34$:

   | Buyer | Low plan $(16,4,4)$ | High plan $(34,4,10)$ | Decline |
   | --- | --- | --- | --- |
   | Low ($a_L=10$) | Buys $4$, $U_L=16-16=0$ | Buys $6$ (demand at $p=4$), $U_L=18-34=-16$ | $0$ |
   | High ($a_H=14$) | Buys $4$ (capped), $U_H=32-16=16$ | Buys $10$, $U_H=50-34=16$ | $0$ |

   Under the tie convention, each buyer selects its intended tariff and the upper bound is attained:
   $$\text{Optimal menu: }(16,\,4,\,4)\text{ and }(34,\,4,\,10),\qquad \Pi_{\text{second}}=40(16)+20(34)=1320.$$

#### 1.d Value of information $f$

Observing types raises profit from $\Pi_{\text{second}}=1320$ to $\Pi_{\text{first}}=1720$ before paying cost $f$. Comparing $1720-f\ge 1320$:
$$f^*=1720-1320=400.$$
Buy the information if $f<400$, decline if $f>400$, and be indifferent at $f=400$.

> **What to write**

Let $x$ be purchases by one consumer. Inverse demand is $a_i-x$, with $a_L=10$ and $a_H=14$. Total willingness to pay is $V_i(x)=a_ix-x^2/2$. Total surplus before fees is $W_i(x)=V_i(x)-4x=(a_i-4)x-x^2/2$. On tariff $(A,p,\bar q)$, the consumer buys $\min\{\bar q,\max(a_i-p,0)\}$ or declines for utility zero.

**1.a First degree.** Set $p=MC=4$ and cap each observed type at its efficient quantity $x_i=a_i-4$. Set the fee equal to the consumer's total surplus at that quantity:
$$x_L=6,\quad A_L=W_L(6)=18,\qquad x_H=10,\quad A_H=W_H(10)=50.$$
Thus the tariffs are $(18,4,6)$ and $(50,4,10)$. Profit is $40(18)+20(50)=1720$. Each type's utility is zero at its assigned plan, so the solution assumes acceptance when indifferent.

**1.b Pooling.** If both types buy the same quantity, the fee is limited by low-type participation and profit is at most $60W_L(6)=1080$. Serving only high types earns at most $20W_H(10)=1000$. For $4\le p\le10$ with a cap covering both demands, let $x=10-p$ be low-type purchases. High-type purchases are $x+4$. Binding low-type participation gives $A=x^2/2$, so total profit is
$$\Pi(x)=60(x^2/2)+(6-x)(60x+80)=480+280x-30x^2.$$
The first-order condition gives $x=14/3$, hence $p=16/3$, $\bar q=26/3$, and $A=98/9$. The pooling tariff is $(98/9,16/3,26/3)$ and profit is $\Pi=3400/3$.

**1.c Second degree.** Let $U_L,U_H$ be the net utilities. The high type can imitate the low plan and purchase $x_L$, which yields $4x_L$ more gross value than for the low type. Low-type participation and high-type incentive compatibility require $U_L\ge0$ and $U_H\ge U_L+4x_L$. Therefore
$$\Pi\le40W_L(x_L)+20W_H(x_H)-80x_L.$$
Maximizing gives $x_L=4$ and $x_H=10$. Set both per-unit prices to 4 and fees to leave $(U_L,U_H)=(0,16)$: $(A_L,p_L,\bar q_L)=(16,4,4)$ and $(A_H,p_H,\bar q_H)=(34,4,10)$. The low type gets $-16$ from the high plan and declines it. The high type gets 16 from either plan. Assuming ties favor the intended high plan, profit is $40(16)+20(34)=1320$.

**1.d Value of information.** Buying information yields $1720-f$, compared with $1320$ without information. Buy when $1720-f\ge1320$, or $f\le400$. The firm is indifferent at $f=400$.

> **Try it.** Why does the low type buy $x_L=4$ under the second-degree menu instead of its efficient $x=6$?
>
> **Answer.** The high type’s incentive constraint leaves it an information rent of $4x_L$. Lowering $x_L$ cuts this rent across all $20$ high types, traded off against the smaller surplus extracted from the $40$ low types.

## Exam-day checklist and course files

### Solve from a blank page

| Problem type | First thing to write | Last thing to check |
| --- | --- | --- |
| Preferences and risk | The ranking rule or list of lottery outcomes and probabilities | The definition or axiom used, and whether answers are in utility or dollars |
| Normal-form equilibrium | Available strategies and payoff order $(u_1,u_2)$ | Pure NE have two bolded marks; check weak vs. strict dominance in IDSDS |
| Sequential equilibrium | Who moves when and what each player observes | Complete contingent plans, including actions after unreached nodes |
| Cournot and welfare | Firm profit = price times own output minus own cost | $Q=\sum_i q_i$, nonnegative best responses, and competitive benchmark for DWL |
| Collusion | Discounted staying stream vs. one-shot cheat + punishment | First punishment period is $t+1$, and Nash punishment is credible |
| Bayesian equilibrium | Type draw, info sets, and contingent plans $S_i$ | Ex ante matrix averages over types; interim checks condition on own type |
| Mechanism or tariff | Utility from every relevant report or tariff and outside option | Participation (IR), incentive compatibility (IC), and profit net of cost |

### Symbols you may want to look up

| Symbol | Read it as |
| --- | --- |
| $x\succeq y$, $x\succ y$, $x\sim y$ | $x$ is at least as good as $y$, strictly better than $y$, and indifferent to $y$ |
| $p$ and $P(Q)$ | A price, and inverse market demand for total quantity $Q$ |
| $q_i$ and $Q_{-i}$ | Firm $i$’s output, and rivals’ combined output |
| $C$, $MC$, $CS$, $PS$, $TS$, $DWL$ | Cost, marginal cost, consumer surplus, producer surplus, total surplus, deadweight loss |
| $\pi$ and $\beta$ (or $\delta$) | Profit, and the discount factor for future payoffs |
| $\theta_i$ and $\rho$ | Player $i$’s private type, and the shared prior distribution over type profiles |
| $A$, $p$, and $\bar q$ in a tariff | Lump-sum entry fee, per-unit charge, and maximum quantity cap |

### Course files

- [Course notes, Chapters 1–8](Course_Notes/Course_Notes_5030_Chapters_1-8.pdf), [syllabus](../Course_Info/Syllabus%20Economics%20511_26-1.pdf), and [December 10 review notes](Review_Session/econ5030_final_review_session_2026-12-10.pdf).
- Problem sets and keys [PS1](Problem_Sets/ProblemSet1/), [PS2](Problem_Sets/ProblemSet2/), [PS3](Problem_Sets/ProblemSet3/), and [PS4](Problem_Sets/ProblemSet4/).
- [2026 midterm](Midterm/Midterm%205030%202026.pdf), [official answer key](Midterm/Answer_Key.pdf), and [midterm study guide](Midterm/ECON5030_Midterm_Study_Guide.pdf).
- [Practice problems](Practice/Practice_Problems.md) and [worked solutions](Practice/Practice_Solutions.md).
