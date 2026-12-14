# ECON 5030 Final Study Guide

Read a problem from the setup through the final check. Then cover the solution and try to reproduce it. If a symbol slips your mind, the start of each chapter defines the notation in use. Each chapter ends with a short problem you can try on your own.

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

**Short on study time?** The review notes flag Bayesian normal form, market games, Cournot, collusion, competitive efficiency, the revelation principle, and price discrimination. Start with the worked problems in Chapters 5 and 7-10, then draw the midterm game matrix in Chapter 3 from memory.

### When you get stuck

> Write what each decision-maker **chooses**, what they **know at the time**, and what each outcome **pays**. Those three lines usually give you the objective, the strategy set, and the first calculation.

[Exam-day checklist and course files](#exam-day-checklist-and-course-files)

## 1. Preferences and utility

> Given a person’s ranking of options, what can we say about whether a best option exists and whether numbers can represent that ranking?

**Course references.** Notes 2.1-2.2, Problem Set 1, midterm Question 1.

### Start with the notation

A **bundle** $x=(x_1,x_2)$ records quantities of two goods. A preference relation compares bundles. The notation $x\succeq y$ means “$x$ is at least as good as $y$.” The strict relation $x\succ y$ means “$x$ is better than $y$.” Indifference, $x\sim y$, means both $x\succeq y$ and $y\succeq x$.

A utility function assigns a number to each bundle. It represents the preference if
$$x\succeq y \quad\Longleftrightarrow\quad u(x)\geq u(y).$$
The number is a label for the ranking. If $u(x)=12$ and $u(y)=6$, this says $x$ is preferred to $y$. Only the order matters. Any strictly increasing transformation of $u$ preserves it.

### Test the preference assumptions

- **Complete:** any two options can be compared. For each $x,y$, either $x\succeq y$ or $y\succeq x$, possibly both.
- **Transitive:** rankings do not cycle. If $x\succeq y$ and $y\succeq z$, then $x\succeq z$.
- **Continuous:** small changes in a bundle do not cause a discontinuous jump in ranking. Formally, the upper and lower contour sets are closed.

Completeness and transitivity are enough to get a utility representation when the choice set is finite. On a continuous set such as $[0,1]^2$, additional structure such as continuity is needed. A best option on a finite set exists under completeness and transitivity. For standard continuous consumer choice, continuity plus a compact budget set ensures a maximum exists.

### Worked example: lexicographic ranking

Suppose $x,y\in[0,1]^2$. A person first compares good 1. Only if the amounts of good 1 tie does good 2 matter. This is called **lexicographic preference**.

1. **Check completeness.** Compare $x_1$ and $y_1$. If one is larger, that bundle wins. If they tie, compare $x_2$ and $y_2$. If those tie too, the bundles are indifferent. Every pair receives a ranking.
2. **Check transitivity.** Suppose $x\succeq y$ and $y\succeq z$. Then $x_1\ge y_1\ge z_1$. If either of those inequalities is strict, $x_1>z_1$. If all three first coordinates tie, the original comparisons imply $x_2\ge y_2\ge z_2$. Either way, $x\succeq z$.
3. **Ask whether a utility number can represent the ranking.** The representation theorem requires continuity. To establish nonexistence in this example, prove it directly. Suppose a real-valued utility $u$ represents the ranking. For every $t\in[0,1]$, $(t,1)\succ(t,0)$, so the open interval $(u(t,0),u(t,1))$ is nonempty. If $t<t'$, then $(t',0)\succ(t,1)$, so $u(t',0)>u(t,1)$ and the two intervals do not overlap. We would have an uncountable collection of pairwise disjoint, nonempty open intervals on the real line. Every such interval contains a rational number, and disjoint intervals must contain different rationals. That would assign a different rational to every real $t\in[0,1]$, which is impossible because the rationals are countable and $[0,1]$ is uncountable. Thus no real-valued utility represents this lexicographic ranking. A sequence also shows the discontinuity: $x^n=(1/n,0)\succ y=(0,1)$ for every $n$, yet $x^n$ approaches $(0,0)\prec y$.

For a proof question, say which assumption is being tested, give the definition, then identify the comparison or sequence that passes or violates it. A concrete counterexample is clearer than saying a property “obviously fails.”

### Choosing a bundle with a budget

A consumer with prices $p=(p_1,p_2)$ and income $w$ chooses from bundles satisfying $p_1x_1+p_2x_2\leq w$. The **Marshallian demand** $D(p,w)$ is the set of utility-maximizing affordable bundles. A maximum is guaranteed on an infinite choice set when, for example, utility is continuous and the feasible set is nonempty and compact. The budget constraint binds when the consumer spends all income. If preferences are locally nonsatiated, leaving money unspent cannot be optimal, so $p\cdot x=w$ at the optimum.

**Cobb-Douglas example.** Let $u(x_1,x_2)=\sqrt{x_1x_2}$ with $p_1=4$, $p_2=1$, and $w=80$. The square root does not affect which bundle maximizes utility, so maximizing $x_1x_2$ would give the same choice. Here we use the original square root to show how the marginal utilities enter the calculation.

1. Both goods must be positive. A bundle with either good equal to zero has utility zero, while an affordable bundle buying some of each has positive utility.
2. Write the Lagrangian $\mathcal L=\sqrt{x_1x_2}+\lambda(80-4x_1-x_2)$.
3. For each good, equate its marginal utility (the derivative with respect to its quantity) to its price times $\lambda$, the multiplier on income. The two equations are $\frac{x_2}{2\sqrt{x_1x_2}}=4\lambda$ and $\frac{x_1}{2\sqrt{x_1x_2}}=\lambda$. Divide the first by the second. The common denominator and $\lambda$ cancel, giving $x_2/x_1=4$. This is the condition that the last dollar spent on each good provides equal marginal utility.
4. Use the budget. Since $x_2=4x_1$, $4x_1+4x_1=80$, so $x_1=10$ and $x_2=40$.
5. Check spending and utility. $4(10)+40=80$, and $u=\sqrt{400}=20$.

The demand formulas are $x_1=w/(2p_1)$ and $x_2=w/(2p_2)$. Each good receives half of income. The **indirect utility** is the utility at the chosen bundle, here $v(p,w)=w/(2\sqrt{p_1p_2})=20$.

**Perfect complements example.** Let $u(x_1,x_2)=\min\{x_1,2x_2\}$, with prices $(3,2)$ and income $80$. The “min” means that the less adequate part of the bundle determines utility. One unit of good 2 works with two units of good 1, so buy in the ratio $x_1=2x_2$. A kit $(2,1)$ costs $2(3)+2=8$. Income buys $80/8=10$ kits, giving $(x_1,x_2)=(20,10)$ and utility $\min\{20,20\}=20$. Spending is $3(20)+2(10)=80$. Buying more of just one good wastes money because the other good limits utility.

**Corner example.** With $u(x_1,x_2)=2x_1+x_2$, prices $(3,1)$, and income $12$, good 1 gives $2/3$ utility per dollar and good 2 gives $1$. Put every dollar into good 2, so $(x_1,x_2)=(0,12)$ and utility is $12$. The other corner, $(4,0)$, gives utility $8$. The marginal utilities per dollar stay constant here, so moving money from good 1 to good 2 always helps. The equality of marginal utility per dollar applies when both goods are bought at an interior optimum.

### Demand checks

Walras’ law says an optimal demand exhausts wealth under local nonsatiation: $p\cdot x=w$. Demand is homogeneous of degree zero in prices and income: multiplying every price and income by the same positive number changes nothing. In the Cobb-Douglas example, doubling prices and income preserves $(10,40)$. Check these identities after solving.

Strictly convex preferences often make demand unique, but strict convexity is sufficient rather than necessary. Perfect complements are convex but not strictly convex, yet their optimal bundle is unique because the fixed proportion and budget line meet at one point. Avoid confusing convex preferences, which favor mixtures of equally good bundles, with a convex utility function. Also distinguish the chosen bundle from its utility number.

> **Try it.** For $u=\sqrt{x_1x_2}$, prices $(2,2)$ and income $40$, find demand and utility.
>
> **Answer.** Each good gets half the budget, so $x_1=10$, $x_2=10$. The utility is $\sqrt{100}=10$, and spending is $40$.

## 2. Choice under risk

> When outcomes are uncertain, how do we compare a lottery with a sure payment?

**Course references.** Notes 2.4-2.5.

### Describe the lottery before evaluating it

A **lottery** assigns probabilities to possible outcomes. Write $L=(p_1,\ldots,p_n)$, where $p_k$ is the probability of outcome $k$, each $p_k\geq0$, and probabilities sum to one. A **von Neumann-Morgenstern utility** $u(k)$ scores each outcome. Under expected utility, the lottery’s value is the probability-weighted average
$$U(L)=\sum_k p_k u(k).$$
Convert each money outcome into utility before averaging. With linear utility, expected dollars give the same ranking.

### Worked example: compare a lottery and a sure amount

Suppose utility of wealth is $u(w)=\sqrt w$. You start with wealth of 100 dollars. A fair coin flip either adds 44 dollars or subtracts 36 dollars. The final wealth amounts are 144 and 64.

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

Expected utility theory represents preferences over lotteries with a utility function over outcomes, provided standard conditions including completeness, transitivity, continuity, and the **independence axiom** hold. Independence says that if you prefer lottery $L$ to $L'$, mixing both with the same third lottery $L''$ in the same proportions does not reverse the ranking. In symbols, $L\succeq L'$ implies $\alpha L+(1-\alpha)L''\succeq\alpha L'+(1-\alpha)L''$ for $0<\alpha\leq1$.

Intuition: the shared part of the two options should not determine which one is better. If the ranking reverses just because an identical background lottery is added to both, independence fails. An expected-utility representation has a special property: the utility of a mixture is the same weighted average of the utilities of its component lotteries.

### A reusable calculation template

For any risk problem, make a table with outcome, probability, and utility. Multiply each utility by its probability and add. To find the certainty equivalent, set utility of a sure wealth equal to the expected utility and solve for wealth. For a risk premium, subtract certainty equivalent from expected wealth. Check that probabilities sum to one and that the certainty equivalent has the right units, dollars rather than utility.

> **Try it.** With $u(w)=\sqrt w$, a lottery gives final wealth $100$ or $36$ with equal probability. Find expected utility and its certainty equivalent.
>
> **Answer.** $EU=\frac12(10)+\frac12(6)=8$. Thus $\sqrt{CE}=8$ and $CE=64$.

## 3. Normal form, timing, and solution concepts

> How do we represent strategic choices, and what makes a strategy profile an equilibrium?

**Course references.** Notes 3.1-3.13, Problem Set 2, midterm Question 2.

### Actions and strategies depend on what a player knows

A normal-form game lists the players, each player’s strategies, and each strategy profile’s payoffs: $G=(N,(S_i),(u_i))$. A payoff pair $(u_1,u_2)$ lists player 1’s payoff first and player 2’s second.

In a simultaneous game, each player chooses an action without seeing the other’s current choice, so strategies are just actions. In a sequential game where player 2 observes player 1, a strategy for player 2 must specify what to do after **every** possible move by player 1, even a move that ultimately is not chosen. If player 1 can choose $a_1$ or $b_1$, player 2’s plans are $cc,cd,dc,dd$. The first letter is the response after $a_1$, and the second after $b_1$. A strategy is a complete plan, not just the action used on the realized path.

### Solve the simultaneous midterm game

Player 1 chooses a row and player 2 chooses a column. Each cell gives the two payoffs in that order. Bold marks a best-response payoff.

| Player 1 \ Player 2 | $c_2$ | $d_2$ |
| --- | --- | --- |
| $a_1$ | (0, **5**) | (**20**, 0) |
| $b_1$ | (**4**, 0) | (0, **10**) |

1. **Find best responses.** If player 2 chooses $c_2$, player 1 prefers $b_1$ because $4>0$. If player 2 chooses $d_2$, player 1 prefers $a_1$ because $20>0$. If player 1 chooses $a_1$, player 2 prefers $c_2$ because $5>0$. If player 1 chooses $b_1$, player 2 prefers $d_2$ because $10>0$.
2. **Check for a pure Nash equilibrium.** A Nash equilibrium is a cell where each player is choosing a best response to the other. No cell meets both conditions. For example $(a_1,c_2)$ gives player 1 an incentive to switch to $b_1$.
3. **Find a mixed equilibrium.** Let $\mu_1$ be the probability player 1 chooses $a_1$, and $\mu_2$ the probability player 2 chooses $c_2$. In a mixed equilibrium, the opponent's mixture makes you indifferent between actions you randomize over.
4. Player 2’s expected payoff from $c_2$ is $5\mu_1$. From $d_2$ it is $10(1-\mu_1)$. Set them equal: $5\mu_1=10(1-\mu_1)$, so $\mu_1=2/3$.
5. Player 1’s payoff from $a_1$ is $20(1-\mu_2)$. From $b_1$ it is $4\mu_2$. Set them equal: $20(1-\mu_2)=4\mu_2$, so $\mu_2=5/6$.
6. **Check.** Both probabilities lie between zero and one. The equilibrium randomizes each player between actions that have equal expected payoffs. The expected payoffs at this equilibrium are $10/3$ for player 1 and $10/3$ for player 2.

A common trap is to make a player indifferent using their own probability. To make player 1 indifferent, vary player 2’s mixture. To make player 2 indifferent, vary player 1’s mixture.

### Dominance, Nash equilibrium, and rationalizability

A strategy is **strictly dominated** if another strategy gives that player a strictly higher payoff against every possible strategy of the others. Repeated deletion of strictly dominated strategies (IDSDS) removes such strategies and then checks again. The remaining strategies are rationalizable when checking for strict domination by pure and mixed strategies. A payoff tie against even one opposing strategy rules out strict dominance by that particular candidate.

A **dominant strategy** is best against every strategy of the opponent. It is stronger than a best response to a particular strategy. A **Nash equilibrium** is a profile where every player’s strategy is a best response to the others’ strategies. Every Nash equilibrium survives deletion of strictly dominated strategies, but surviving strategies need not form a Nash equilibrium. Check each player’s incentives in the original game when testing equilibrium.

### Sequential games and subgame perfection

A **subgame perfect Nash equilibrium** (SPNE) is a Nash equilibrium that remains a Nash equilibrium in every subgame. A subgame starts at a node that is alone in its information set, includes every successor, and keeps all later information sets intact. For a finite game with perfect information, solve by **backward induction**.

In the midterm’s sequential version, player 1 chooses $a_1$ or $b_1$, then player 2 observes and chooses $c_2$ or $d_2$. Player 2 now needs a separate action after each first move.

#### Step 1. Expand the matrix into plans

| Player 1 \ Player 2 | $cc$ | $cd$ | $dc$ | $dd$ |
| --- | --- | --- | --- | --- |
| $a_1$ | (0, **5**) | (**0**, **5**) | (**20**, 0) | (**20**, 0) |
| $b_1$ | (**4**, 0) | (**0**, **10**) | (4, 0) | (0, **10**) |

For example, $dc$ means play $d_2$ after $a_1$ and $c_2$ after $b_1$. Use the first letter to fill the $a_1$ row and the second letter to fill the $b_1$ row. Player 2’s plan $cd$ strictly dominates $dc$: player 2 gets $5$ instead of $0$ in the first row and $10$ instead of $0$ in the second.

#### Step 2. Mark the best responses

Check player 1 down each column and player 2 across each row. Against the column $cd$, both first moves give player 1 a payoff of $0$, so mark both. The cells with two bold payoffs are the two pure Nash equilibria, $(a_1,cd)$ and $(b_1,cd)$.

#### Step 3. Solve the actual game backward

After $a_1$, player 2 compares 5 from $c_2$ with 0 from $d_2$, so chooses $c_2$. After $b_1$, player 2 compares 0 from $c_2$ with 10 from $d_2$, so chooses $d_2$. Anticipating these choices, player 1 compares 0 from $a_1$ with 0 from $b_1$. Both are best responses. The two pure SPNE are $(a_1,cd)$ and $(b_1,cd)$. Player 1 can also mix between them with any probability while player 2 uses $cd$.

Nash equilibrium alone can support a noncredible threat: player 2 might claim they would choose an action after a history that is never reached, even though that action would not be optimal there. SPNE rules out such plans by requiring optimal behavior in every subgame. When finding an SPNE, write the response at each decision node before solving the first player’s choice.

**Pareto check.** The equilibrium outcome $(0,5)$ from choosing $a_1$ is Pareto dominated by $(0,10)$ from choosing $b_1$. Player 1 gets zero at both and player 2 prefers 10 to 5. Any mixture that gives positive probability to $a_1$ also gives player 2 less than 10. Choosing $b_1$ for sure is Pareto efficient because 10 is player 2’s highest possible payoff and the only way to get it gives player 1 zero.

### Beliefs at information sets

A **belief** is a player’s probability distribution over nodes in an information set when they cannot tell which node has been reached. In a perfect-information tree, each decision node is its own information set and there is no uncertainty about the history. In games with imperfect information, an equilibrium analysis must specify beliefs where relevant and ensure actions are optimal given those beliefs. Don’t treat an unobserved move as though it were observed. In this course’s Bayesian games, uncertainty about another player’s type is represented by a prior and the player’s type-dependent strategy, covered in the later chapter.

> **Try it.** Player 1 chooses $L$ or $R$. Player 2 observes and then chooses $U$ or $D$. Player 2 gets 3 after $(L,U)$ and 1 after $(L,D)$, then 0 after $(R,U)$ and 2 after $(R,D)$. What does player 2 plan in an SPNE?
>
> **Answer.** After $L$, choose $U$ since $3>1$. After $R$, choose $D$ since $2>0$. The complete plan is $UD$.

## 4. Market games, efficiency, and equity

> How do we tell whether trade or production creates total gains, and whether those gains are distributed fairly?

**Course references.** Notes 4.2, 4.4-4.7 and 5.2, midterm Question 3, review-session notes.

### Separate total value from who receives it

A competitive market gives buyers and sellers opportunities to trade at a price. A buyer’s **willingness to pay** (WTP) is the most they would pay for a unit. A seller’s **willingness to sell** (WTS) is the least they would accept. Consumer surplus is $CS=WTP-price$. Producer surplus is $PS=price-WTS$. Total surplus is $TS=CS+PS$, the combined gain from trade.

An allocation is **Pareto efficient** if there is no feasible alternative that makes someone better off without making anyone worse off. Pareto efficiency describes whether easy gains remain, not whether the distribution is fair. **Equity** requires a fairness criterion. For example, Rawlsian maximin evaluates an allocation by the payoff of its worst-off person. Minimizing payoff differences is another criterion. Different criteria can rank allocations differently.

### Worked example: identify gains from trade

A buyer values one unit at 12 dollars and a seller would accept at least 5 dollars. If the sale price is 8 dollars, then $CS=12-8=4$ and $PS=8-5=3$. Total surplus is $7$, equal to the buyer’s and seller’s combined gain $12-5$. The price divides the surplus, while the gap between value and cost determines its total size.

If price rises to 11, the buyer gets surplus of 1 and the seller gets 6. Total surplus remains $7$ as long as the unit still trades and there are no additional costs. A price transfer between buyer and seller changes distribution, not total surplus.

### Exchange versus production

In a pure exchange setting, existing goods are reallocated among consumers. With well-behaved preferences and competitive trade, there is no production decision distorting how much is made. Information problems or transaction costs can still prevent gains from trade.

With production and market power, firms choose quantities and account for how extra output lowers the market price. The result can be $P>MC$, where $MC$ is marginal cost. An efficient quantity instead expands production until willingness to pay, represented by demand price $P$, equals marginal cost. Units where $P>MC$ would create surplus if produced, so stopping early leaves **deadweight loss** (DWL): gains from mutually beneficial trades that never occur.

### Worked example: identify the missing trades

Suppose buyers value three successive units at 12, 9, and 6 dollars. The corresponding units cost 3, 5, and 7 dollars to produce.

| Unit | Buyer’s value | Cost to make it | Gain if produced and traded |
| ---: | ---: | ---: | ---: |
| 1 | 12 | 3 | $12-3=9$ |
| 2 | 9 | 5 | $9-5=4$ |
| 3 | 6 | 7 | $6-7=-1$ |

1. **Find the efficient quantity.** Make units 1 and 2 because each adds positive surplus. Total surplus is $9+4=13$. Making unit 3 would lower it to $12$.
2. **Compare with what actually trades.** If a firm with market power produces only unit 1, total surplus is $9$.
3. **Identify the lost surplus.** The missing second unit would contribute $4$, so $DWL=13-9=4$. Chapter 5 does the same comparison with a continuous demand and cost curve.

In the **fixed endowment** version of midterm Q3, firms already hold the goods. The relevant benchmark is the best allocation of the available goods, taking willingness to sell as given. In the **production** version, the benchmark also asks which units should be made. Chapter 6 explains the competitive benchmark and the theorem behind it.

> **Try it.** A buyer’s WTP is 9, a seller’s WTS is 4, and price is 6 dollars. Find each surplus and total surplus.
>
> **Answer.** Consumer surplus is $3$, producer surplus is $2$, and total surplus is $5$, equal to $9-4$.

## 5. Cournot: firms choose quantities

> If each firm chooses how much to produce while anticipating the quantities produced by its rivals, how do we find the equilibrium and measure the inefficiency it creates?

**Course references.** Notes 4.7, Problem Set 3, midterm Question 3.

### Start with the pieces of the problem

Cournot is a quantity-setting game. Firms choose quantities at the same time. Total market output is $Q=\sum_i q_i$, and inverse demand $P(Q)$ tells us the price buyers are willing to pay for that total quantity. Firm $i$'s profit is

$$\pi_i(q_i,Q_{-i})=P(q_i+Q_{-i})q_i-C_i(q_i),$$

where $q_i$ is firm $i$'s output, $Q_{-i}$ is the combined output of its rivals, and $C_i$ is its cost. A **best response** is the profit-maximizing output for each possible rival output. A **Cournot equilibrium** is a set of outputs where every firm is choosing a best response to the others.

When solving, keep $Q_{-i}$ fixed while differentiating with respect to $q_i$. Write the separate best-response conditions before imposing symmetry. A firm cannot choose negative production. If the unconstrained best response is negative, the correct corner is $q_i=0$. For a price-taking firm, similarly, choose the output where price equals marginal cost when possible, and choose zero when the first unit would cost more than its sale price. These rules apply to the rising marginal-cost examples here with no fixed cost.

### Worked example: midterm Cournot duopoly

Two firms face inverse demand $P(Q)=20-Q$. Each firm has cost $C(q_i)=q_i^2$. Find the best responses, equilibrium, and surplus.

#### Step 1. Write one firm's profit

Let firm $j$ be the rival. Then $Q=q_i+q_j$ and

$$\pi_i=(20-q_i-q_j)q_i-q_i^2.$$

The first term is sales revenue, price times the firm's own quantity. The second is the firm's cost. The rival's quantity is taken as given when firm $i$ chooses $q_i$.

#### Step 2. Find the best response

Differentiate with respect to $q_i$ and set the derivative equal to zero for an interior optimum:

$$\frac{\partial\pi_i}{\partial q_i}=20-q_j-2q_i-2q_i=0.$$

The first $-2q_i$ comes from expanding revenue, and the second comes from differentiating cost $q_i^2$. Rearranging gives

$$q_i=BR_i(q_j)=\max\left\{\frac{20-q_j}{4},0\right\}.$$

This line slopes down. If the rival produces more, the market price falls and the best response is to produce less. The maximum with zero handles the nonnegative-output constraint. For example, if $q_j=24$, the expression before the maximum is $-1$, so the best response is shut down, $q_i=0$.

To sketch the response diagram, put $q_1$ on the horizontal axis and $q_2$ on the vertical. Firm 2’s curve is $q_2=(20-q_1)/4$ while positive, running from $(0,5)$ to $(20,0)$. Firm 1’s curve is $q_1=(20-q_2)/4$ while positive, running from $(5,0)$ to $(0,20)$. On each curve, output stays at zero beyond the rival-output cutoff of 20. The intersection is where both firms are best responding.

#### Step 3. Solve for the equilibrium

Both best responses are positive at equilibrium. If one firm produced zero, the other would produce $20/4=5$, which gives the first firm a positive best response of $(20-5)/4$. In the interior, the equations are $4q_1+q_2=20$ and $q_1+4q_2=20$. Subtracting gives $3(q_1-q_2)=0$, so the two quantities are equal. Call that common quantity $q^c$.

$$q^c=\frac{20-q^c}{4},\qquad 5q^c=20,\qquad q^c=4.$$

Thus $Q^c=4+4=8$ and $p^c=20-8=12$. The superscript $c$ denotes the Cournot outcome.

#### Step 4. Compute profits and surplus

Each firm's profit is $12(4)-4^2=32$. Consumer surplus is the area of the triangle under inverse demand and above the market price:

$$CS=\frac12(20-12)(8)=32.$$

The aggregate supply curve is the horizontal sum of firms' marginal cost curves. Since each firm's marginal cost is $MC_i(q_i)=2q_i$, a price-taking firm supplies $q_i=p/2$ when price is nonnegative. With two firms the industry supply is $Q=p$, or $p=Q$. Total surplus at an output equals willingness to pay for the units sold, less production cost. Here it is $TS=CS+\pi_1+\pi_2=32+32+32=96$.

#### Step 5. Compare with the efficient quantity

Set buyer willingness to pay equal to the industry marginal cost for the last unit, $20-Q=Q$. This gives $Q^*=10$ and $p^*=10$. At that output, $CS^*=\tfrac12(20-10)(10)=50$ and $PS^*=\tfrac12(10)(10)=50$, so efficient total surplus is $100$.

Cournot sells only 8 units. At $Q=8$, the demand curve is at 12 and industry marginal cost is 8. The deadweight-loss triangle has height $12-8=4$ and width $10-8=2$. Its area is $DWL=\tfrac12(4)(2)=4$, which matches $TS^*-TS^c=100-96=4$.

Competition raises total surplus from 96 to 100. Consumers gain $50-32=18$ and producers lose $64-50=14$. The net gain of 4 illustrates how aggregate efficiency and the distribution of surplus answer different questions.

![Midterm Q3. Demand and industry marginal cost meet at (10, 10). The shaded region is the surplus lost between 8 and 10 units.](Figures/Cournot_Welfare.png)

### The general oligopoly formulas

Problem Set 3 uses $P(Q)=200-Q$ and $C_i(q_i)=cq_i^2/2$, where $c>0$ and $n$ firms are identical. Marginal cost is $MC_i=cq_i$. For any firm, fixing rivals' combined output $Q_{-i}$ gives

$$\pi_i=(200-q_i-Q_{-i})q_i-\frac{c}{2}q_i^2,$$

and

$$BR_i(Q_{-i})=\max\left\{\frac{200-Q_{-i}}{2+c},0\right\}.$$

In a symmetric equilibrium, each firm produces $q^c$ and rivals together produce $(n-1)q^c$. Substitute this into the best response only after deriving it:

$$q^c=\frac{200-(n-1)q^c}{2+c},\quad q^c=\frac{200}{n+1+c},\quad Q^c=\frac{200n}{n+1+c},\quad p^c=\frac{200(1+c)}{n+1+c}.$$

Individual profit, consumer surplus, total surplus, and deadweight loss are

$$\pi^c=\frac{20000(2+c)}{(n+1+c)^2},\quad CS=\frac{20000n^2}{(n+1+c)^2},$$

$$TS=\frac{20000n(n+2+c)}{(n+1+c)^2},\quad DWL=\frac{20000n}{(n+c)(n+1+c)^2}.$$

At $n=2$ these expressions reduce to the PS3 duopoly results. To recover the midterm, replace the demand intercept 200 by 20 and set $c=2$ so that each cost is $q_i^2$. With $n=2$, the quantity formula becomes $20/(2+1+2)=4$, as above.

### Constant marginal cost

If $P(Q)=a-bQ$ with $b>0$ and each unit costs a constant $c<a$, profit is $(a-c-bQ_{-i}-bq_i)q_i$. The derivative is $a-c-bQ_{-i}-2bq_i$. Setting it to zero and using $Q_{-i}=(n-1)q_i$ gives the following for $n$ identical firms.

$$
\begin{aligned}
q^c&=\frac{a-c}{b(n+1)}, &
Q^c&=\frac{n(a-c)}{b(n+1)}, &
P^c&=c+\frac{a-c}{n+1}.
\end{aligned}
$$

The competitive quantity is $Q^*=(a-c)/b$. Cournot leaves a triangle with width $Q^*-Q^c=(a-c)/[b(n+1)]$ and height $P^c-c=(a-c)/(n+1)$. Thus $DWL=(a-c)^2/[2b(n+1)^2]$. In this constant-cost model, more firms push price toward $c$ and deadweight loss toward zero.

### Cournot with differentiated products

Problem Set 3 question 3 gives each firm its own inverse demand:

$$P_1=18-q_1-\gamma q_2,\qquad P_2=18-q_2-\gamma q_1,$$

where $0\le\gamma\le1$ measures how strongly firm 2's output affects firm 1's price, and vice versa. There are no production costs. Profits are $\pi_1=P_1q_1$ and $\pi_2=P_2q_2$. Differentiating with respect to a firm's own quantity gives

$$BR_1(q_2)=\max\left\{\frac{18-\gamma q_2}{2},0\right\},\qquad BR_2(q_1)=\max\left\{\frac{18-\gamma q_1}{2},0\right\}.$$

The symmetric solution is $q_1=q_2=18/(2+\gamma)$ and $p_1=p_2=18/(2+\gamma)$. As $\gamma$ rises, products become closer substitutes in this demand system. Each rival's output then has a stronger effect on a firm's price, lowering equilibrium quantities per firm, prices, and profits.

**Related PS3 case.** In the Bertrand game, firms choose prices. PS3 question 4 combines price-setting with increasing marginal cost. The key reports no pure Nash equilibrium and a mixed-price range of about 6.60 to 10, with expected profit about 21.8. This example appears in PS3. The December review notes highlight Cournot.

> **Try it.** With $n=3$, $c=1$, and $P=200-Q$, find each firm's equilibrium output and the price.
>
> **Answer.** $q^c=200/(3+1+1)=40$, so $Q^c=120$ and $p^c=80$.

## 6. Competition and the first welfare theorem

> What does perfect competition guarantee about efficiency, and what can it tell us about who receives the gains from trade?

**Course references.** Notes 4.7 and 5.1-5.2, midterm Question 3, December 10 final review notes.

### The market benchmark

A competitive equilibrium combines individually optimal decisions with markets that clear. Each firm treats prices as given and chooses an output maximizing profit. Each consumer chooses a preferred affordable bundle. A market clears when total demand equals total supply for every good. Prices coordinate those decisions.

For the Cournot example in Section 5, competition means firms no longer account for the effect their own quantity has on market price. A firm chooses where $p=MC_i$, provided a positive output is profitable. With $P(Q)=20-Q$ and $MC_i(q_i)=2q_i$, two firms' supplies sum to $Q=p$. Equating supply with demand gives $20-Q=Q$, or $Q^*=10$, $p^*=10$. This is efficient because every unit with willingness to pay at least its marginal production cost is traded. A unit beyond $Q=10$ would cost more to produce than buyers value it.

Market power changes this calculation. In Cournot, each firm knows that adding output reduces the price on all its units. The first-order condition is

$$P(Q)+q_iP'(Q)=C_i'(q_i).$$

Since $P'(Q)<0$, the firm chooses a point where price exceeds marginal cost. The missing units between the market-power quantity and the competitive quantity create deadweight loss. In the numerical example, Cournot output is $8$ and competition output is $10$.

### From individual choices to economy-wide efficiency

An allocation is **Pareto efficient** if there is no feasible change that makes someone strictly better off while leaving everyone else at least as well off. The first welfare theorem says that, under assumptions including continuous preferences and local nonsatiation, every competitive equilibrium allocation is Pareto efficient. Local nonsatiation means that within every neighborhood of any bundle there is some bundle the consumer strictly prefers.

**Proof idea.** Suppose a feasible reallocation made someone strictly better off and everyone else at least as well off. At the equilibrium prices, the strictly better bundle must cost more than that consumer's budget, or they could have chosen it. Every weakly better bundle must cost at least its consumer's budget: if it cost less, local nonsatiation would give a nearby, strictly better affordable bundle. Adding up, the proposed bundles cost more than all household income. Yet feasibility limits their value to the value of endowments and production, and the original firms were already maximizing profits at those prices. The proposed allocation therefore costs no more than total household income. Those inequalities contradict each other.

An allocation may be both Pareto efficient and highly unequal. To evaluate equity, first specify a criterion, such as maximizing the welfare of the worst-off person or minimizing payoff differences. Different criteria can rank efficient outcomes differently.

The second welfare theorem gives a related result. Under convexity assumptions, any Pareto-efficient allocation can be supported as a competitive equilibrium after suitable lump-sum transfers. The transfer changes who has purchasing power before trade without changing the incentives attached to each traded unit.

Competition alone cannot guarantee these results when core assumptions fail. Market power, externalities, public goods, missing markets, adverse selection, and moral hazard can all prevent private prices from reflecting the full social cost or benefit of a decision.

### A useful comparison: producing versus trading an endowment

The midterm question asks what changes when firms are endowed with a fixed quantity $q^c$ instead of choosing production, with willingness to sell per unit bounded above by $2q^c=8$. In the production version, a Cournot firm chooses an inefficiently low quantity because it internalizes the effect on the price. With a fixed endowment, production has already occurred. Owners decide whether to exchange units, and any mutually beneficial exchange takes place. At the fixed total endowment of 8, buyers value the marginal unit at 12, above the stated willingness to sell. Under the answer key’s exchange assumptions, all 8 units trade and the efficient benchmark is the best use of those 8 units. The distinction is whether the strategic choice determines how many units get made or only who holds already available units.

> **Try it.** If an equilibrium is Pareto efficient, must it be equitable?
>
> **Answer.** No. Pareto efficiency rules out a feasible Pareto improvement, but does not compare how evenly the resulting benefits are distributed.

## 7. Repeated games and collusion

> When can the prospect of future cooperation make firms keep a cartel agreement today?

**Course references.** Notes Chapter 6, Problem Set 4 (Incentives and Collusion), December 10 final review notes.

### Compare today's gain with tomorrow's loss

A repeated game plays the same stage game over multiple periods. With perfect monitoring, players observe past actions. At period $t$, the history $h_t=(a_0,\ldots,a_{t-1})$ lists the action profiles through last period. A repeated-game strategy specifies today’s action for every possible history. If $u_i(a_t)$ is player $i$’s period-$t$ payoff, their discounted total is $\sum_{t=0}^{\infty}\beta^t u_i(a_t)$. A **grim-trigger strategy** says to cooperate while everyone has cooperated, then switch permanently to the one-shot Nash equilibrium after any deviation. The discount factor $\beta\in(0,1)$ measures how much a firm values next period's payoff relative to today's. A payoff $x$ earned every period has present value $x+\beta x+\beta^2x+\cdots=x/(1-\beta)$.

For collusion to work, a firm must prefer following its quota forever over deviating once and receiving the Nash punishment forever afterward. Let $\pi_C$ be its per-period collusive profit, $\pi_D$ its profit in the single deviation period, and $\pi_N$ its per-period Nash profit after punishment. The condition is

$$\frac{\pi_C}{1-\beta}\ge\pi_D+\frac{\beta\pi_N}{1-\beta},\qquad \beta\ge\beta^*=\frac{\pi_D-\pi_C}{\pi_D-\pi_N}.$$

The numerator is the one-time gain from cheating. The denominator compares the one-time deviation payoff with the per-period Nash payoff. An equivalent way to see the trade-off is $\pi_D-\pi_C\le \beta(\pi_C-\pi_N)/(1-\beta)$. Cheating earns the left-hand side today and gives up the discounted future stream on the right. A higher required $\beta^*$ means firms must be more patient for collusion to be sustainable. To verify a proposed strategy is a subgame-perfect equilibrium, check that it remains optimal after every history. Under perfect monitoring, the one-shot-deviation principle lets us check whether a firm can gain from changing only its current action after any history.

### Worked example: Problem Set 4, two firms

The stage game is Cournot with $P(Q)=20-Q$ and constant marginal cost $2$. The firms target the monopoly price and use permanent reversion to the one-shot Cournot equilibrium as punishment.

#### Step 1. Find collusive output and profit

A monopolist's profit is $(P-2)Q=(18-Q)Q$. Its first-order condition is $18-2Q=0$, so total cartel output is $Q^M=9$, the price is $11$, and two firms split output equally. Each produces $q_C=9/2$ and earns

$$\pi_C=(11-2)\frac92=\frac{81}{2}=40.5.$$

#### Step 2. Find what one firm earns by cheating

If firm 2 keeps producing $9/2$, firm 1 chooses $q_1$ to maximize $(18-9/2-q_1)q_1$. Differentiating gives $18-9/2-2q_1=0$, so $q_D=27/4$. The deviating firm's profit is its margin times output. At the optimum the margin is also $q_D$, giving $\pi_D=(27/4)^2=729/16=45.5625$.

#### Step 3. Find punishment profit

In the one-shot Cournot equilibrium, each firm best responds to the other. The best response is $q_i=(18-q_j)/2$. Under symmetry, $q_N=(18-q_N)/2$, so each produces $6$. The price is $8$ and each firm's profit is $(8-2)6=36$. Thus $\pi_N=36$.

#### Step 4. Calculate and interpret the threshold

Substitute these three per-firm profits:

$$\beta^*=\frac{729/16-81/2}{729/16-36}=\frac{81/16}{153/16}=\frac9{17}\approx0.529.$$

So collusion is sustainable when $\beta\ge9/17$. For example, at $\beta=0.6$, cooperation is worth $40.5/(1-0.6)=101.25$. Deviating now and being punished later is worth $45.5625+0.6(36)/(1-0.6)=99.5625$, so cooperation is better. The immediate deviation pays more, but it costs enough future profit to deter cheating.

### More firms and finite repetition

For $n$ symmetric firms in the same market, cartel output stays at $9$, so each firm's quota is $9/n$ and its collusive profit is $\pi_C=81/n$. A single firm deviating while all rivals keep their quotas best responds to $Q_{-i}=9(n-1)/n$. Substitute in its best response to get $q_D=(18-Q_{-i})/2=9(n+1)/(2n)$. In the one-shot Nash punishment, plug $Q_{-i}=(n-1)q_N$ into the same response and solve for $q_N=18/(n+1)$. The first-order condition makes the per-unit margin equal to own quantity in both calculations, so $\pi_D=81(n+1)^2/(4n^2)$ and $\pi_N=324/(n+1)^2$. Substitution for $n\ge2$ gives

$$\beta^*(n)=\frac{(n+1)^2}{n^2+6n+1}.$$

The threshold increases with the number of firms: each cartel member receives a smaller quota, making its temptation to expand harder to deter. Cournot Nash reversion is credible because it is the stage-game equilibrium. By contrast, a punishment that asks firms to take an action that is not a best response after a deviation may not be credible.

Infinite repetition matters. With a known finite final period, reason backward. In the final period there is no future punishment, so each firm plays the one-shot Nash action. Knowing that, there is no benefit to cooperate in the period before the last. Repeating this logic implies defection in every period in the unique subgame-perfect equilibrium of the finitely repeated Prisoner's Dilemma. Cooperation can still occur in an infinitely repeated game because there is always a future period in which deviations can be punished.

**Quick version with the Prisoner's Dilemma.** Cooperation pays 3, a one-period deviation pays 5, and punishment pays 1 per period. Compare $3/(1-\beta)$ with $5+\beta/(1-\beta)$. Multiplying by $1-\beta$ gives $3\ge5-4\beta$, or $\beta\ge1/2$.

The same comparison applies to repeated Bertrand pricing. A high price can be sustained under grim trigger if the discounted stream from cooperation beats the one-time gain from undercutting followed by Nash-price punishment. In the course's example, the threshold is $\beta\ge1/2$. The folk theorem with Nash reversion (Theorem 6.9) formalizes this idea. In the notes’ finite stage game with perfect monitoring, a pure Nash punishment, and a public random draw, sufficiently patient players can sustain any feasible average payoff vector that gives everyone strictly more than their punishment payoff.

**Entry.** Chapter 6 also checks external stability. Even if every incumbent chooses to honor the agreement, a new firm could enter when its expected profit covers its entry cost. In the entry-then-Cournot example, entry can be profitable for the entrant and reduce total surplus.

> **Try it.** In the two-firm example, what happens at $\beta=0.5$?
>
> **Answer.** Since $0.5<9/17$, the deviation is profitable, so the proposed collusive strategy is not an equilibrium.

## 8. Incomplete information and Bayesian games

> How do you solve a game when one player knows something the other player cannot see?

**Course references.** Course notes Chapter 7, especially sections 7.2-7.4; Problem Set 4, part 4; December 10 final review notes.

### Start with the information problem

Incomplete information means a player does not know some payoff-relevant fact when choosing an action. A **type** records that private information, such as a seller's quality or a player's preference. The **prior** is the probability distribution over types before players observe their own information. An action is a move made at a decision point. A strategy is a complete plan specifying a move for every type the player might have.

#### The market for lemons

Suppose a used car is high quality with probability $1/2$ and low quality with probability $1/2$. A buyer values a high-quality car at $10{,}000$ and a low-quality car at $4{,}000$. Sellers value their own high-quality car at $8{,}000$ and their low-quality car at $3{,}000$. Sellers know quality. Buyers do not.

1. If quality were visible, high-quality trade could occur at a price between $8{,}000$ and $10{,}000$. Both sides would gain. Low-quality trade could also occur between $3{,}000$ and $4{,}000$.
2. If buyers cannot distinguish the cars and believe each quality is equally likely, their expected value is $0.5(10{,}000)+0.5(4{,}000)=7{,}000$.
3. A buyer will not offer more than $7{,}000$ for an unknown car. A high-quality seller, who gives up something worth $8{,}000$, will not accept that offer.
4. High-quality cars leave the market. The remaining cars are low quality, which buyers value at $4{,}000$ and sellers at $3{,}000$. Trade can happen at a price between those amounts.

The market may still trade low-quality cars, but the valuable high-quality trades have disappeared. This is **adverse selection**: hidden characteristics change who chooses to participate. The expected value of $7{,}000$ applies while buyers believe both qualities remain available. Once high-quality sellers exit, rational beliefs and offers change.

### Representing a Bayesian game

A finite Bayesian game has players $N$, action sets $A_i$, type sets $\Theta_i$, a common prior $\rho$, and payoff functions $u_i(a;\theta)$. A **pure strategy** for player $i$ maps each of that player's types to an action, $s_i: \Theta_i\to A_i$. If a player has two types and two actions, that player's pure strategies are the four contingent plans $HH, HT, TH, TT$. Letters give actions in type order. With $r$ available actions for each of $k$ types, there are $r^k$ plans.

An **ex ante payoff** averages across possible types before anyone learns their type. An **interim payoff** is calculated after a player learns their own type, so it averages only across the remaining uncertainty about other players. A **Bayesian Nash equilibrium (BNE)** is a strategy for each player such that every positive-probability type chooses an action maximizing its conditional expected payoff, given the other players' strategies. In symbols, type $\theta_i$ chooses an action $a_i$ that maximizes

$$\sum_{\theta_{-i}}\rho(\theta_{-i}\mid\theta_i)\,u_i(a_i,s_{-i}(\theta_{-i});\theta).$$

Read $-i$ as “everyone except $i$.” The probability $\rho(\theta_{-i}\mid\theta_i)$ conditions on the type that player $i$ actually knows. In the ex ante normal form, each full plan can optimize its action separately for each positive-probability type. This is why Nash equilibrium of the ex ante table corresponds to Bayesian Nash equilibrium.

### Worked example: Problem Set 4, part 4

Nature draws Player 2's type. Type 1 occurs with probability $\mu$, and type 2 with probability $1-\mu$. Player 1 does not see the draw. Player 2 observes their own type. Both choose simultaneously from $h$ and $t$. To draw the game tree, put Nature’s draw first. In a tree that draws player 1’s move next, tie their two nodes together in one information set, using a dashed line to show they cannot observe the type. For player 2, tie together the two nodes after $h_1$ and $t_1$ within each type. Each of those information sets hides player 1’s move while keeping player 2’s own type known.

Player 1 gets $4$ when actions match and $1$ when they differ. Type 1 of Player 2 gets $2$ when actions differ and $0$ when they match. Type 2 gets $2$ when actions match and $0$ when they differ. Payoff pairs are ordered $(u_1,u_2)$.

#### Step 1. List complete strategies

Player 1 has one type, so $S_1=\{h_1,t_1\}$. Player 2 must say what they would do for either type, so $S_2=\{HH,HT,TH,TT\}$. For example, $HT$ means play $h_2$ as type 1 and $t_2$ as type 2.

#### Step 2. Fill the ex ante payoff table

Weight each type's realized payoff by its probability. For example, when Player 1 chooses $h_1$ and Player 2 uses $HT$, type 1 chooses $h_2$, giving Player 1 payoff $4$. Type 2 chooses $t_2$, giving Player 1 payoff $1$. Thus Player 1's expected payoff is $4\mu+1(1-\mu)=1+3\mu$. Player 2 gets $0$ in either case. For a cell where both scores vary by type, take $(h_1,HH)$: the type-1 outcome is $(4,0)$ and the type-2 outcome is $(4,2)$, giving $(4,2(1-\mu))$.

| | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | $(4,\ 2(1-\mu))$ | $(1+3\mu,\ 0)$ | $(4-3\mu,\ 2)$ | $(1,\ 2\mu)$ |
| $t_1$ | $(1,\ 2\mu)$ | $(4-3\mu,\ 2)$ | $(1+3\mu,\ 0)$ | $(4,\ 2(1-\mu))$ |

#### Step 3. Find Player 2's type-by-type best responses

Let $x=\Pr(h_1)$. Type 1 compares $h_2$ with $t_2$. For this type, $h_2$ pays $2$ when player 1 chooses $t_1$, which has probability $1-x$. Action $t_2$ pays $2$ when player 1 chooses $h_1$, which has probability $x$. The payoff difference is $u_2(h_2)-u_2(t_2)=2(1-x)-2x=2(1-2x)$. Type 1 chooses $h_2$ if $x<1/2$, chooses $t_2$ if $x>1/2$, and is indifferent at $x=1/2$.

Type 2 prefers to match, so the payoff difference reverses: $u_2(h_2)-u_2(t_2)=2x-2(1-x)=2(2x-1)$. For $0<\mu<1$, Player 2's best-response plan is therefore $HT$ when $x<1/2$, $TH$ when $x>1/2$, and any mixture of contingent actions when $x=1/2$.

#### Step 4. Find Player 1's best response

Let $y=\Pr(h_2\mid\theta_2=1)$ and $z=\Pr(h_2\mid\theta_2=2)$. The unconditional probability of facing $h_2$ is $r=\mu y+(1-\mu)z$. If Player 1 chooses $h_1$, expected payoff is $1+3r$. If they choose $t_1$, it is $4-3r$. The difference is $3(2r-1)$. Thus Player 1 chooses $h_1$ when $r>1/2$, chooses $t_1$ when $r<1/2$, and can mix only when $r=1/2$.

#### Step 5. Match best responses to find every equilibrium

Start with the “dots” in the ex ante table at $\mu=1/4$. The largest first payoff in each column gives a row best response: $h_1$ in $HH$, $t_1$ in $HT$, $h_1$ in $TH$, and $t_1$ in $TT$. The largest second payoff in the $h_1$ row is $2$ at $TH$. In the $t_1$ row it is $2$ at $HT$. The cells $(h_1,TH)$ and $(t_1,HT)$ each have both marks. For a mixed equilibrium, try $y=z=1/2$. This makes $r=1/2$, so $x=1/2$ also fits player 1's incentives and keeps both types of player 2 indifferent.

For general $0<\mu<1$, when $x<1/2$ player 2 uses $HT$ so $r=\mu$. When $x>1/2$ player 2 uses $TH$ so $r=1-\mu$. Compare those probabilities with $1/2$ to see whether player 1's proposed action is a best response. When $x=1/2$, player 1 needs $r=1/2$ and both types of player 2 already accept any mix. This gives the full table:

| Prior | Equilibrium conditions |
| --- | --- |
| $0<\mu<1/2$ | $(t_1,HT)$, $(h_1,TH)$, and any mixture with $x=1/2$ and $r=1/2$ |
| $\mu=1/2$ | Plan $HT$ for $x<1/2$, plan $TH$ for $x>1/2$, and $y+z=1$ for $x=1/2$ |
| $1/2<\mu<1$ | $x=1/2$ with $r=1/2$ |

At $\mu=0$, type 1 never occurs and its action has no effect on expected payoffs. Equilibria satisfy $(x,z)=(0,0),(1,1),(1/2,1/2)$, with $y$ arbitrary. At $\mu=1$, type 2 never occurs. Equilibrium satisfies $(x,y)=(1/2,1/2)$, with $z$ arbitrary. These arbitrary probabilities belong to zero-probability types, so they do not change realized play.

### Two shorter examples from the notes

**Private preferences in the Prisoner's Dilemma (7.3).** The selfish type strictly prefers $F$ regardless of the opponent’s action. The social type strictly prefers $Q$. With both types present, this gives the unique equilibrium plan $FQ$ for each player.

**Coordination (7.4.6).** Each player prefers matching on $A$ as type $a$ and on $B$ as type $b$. A match on the preferred action pays 2, a match on the other action pays 1, and a mismatch pays 0. Let $\lambda$ be the independent probability of type $a$. If the other player follows the plan “play your type,” they play $A$ with probability $\lambda$. Type $a$ compares $2\lambda$ from $A$ with $1-\lambda$ from $B$, so needs $\lambda\ge1/3$. Type $b$ compares $2(1-\lambda)$ from $B$ with $\lambda$ from $A$, so needs $\lambda\le2/3$. Both conditions hold for $1/3\le\lambda\le2/3$.

### Signaling and hidden action

**Signaling** occurs when an informed player takes an observable action that may reveal their type. A high-ability worker, for example, might acquire education because it is cheaper for the high type than for the low type. A **separating equilibrium** has different types choose distinguishable signals, allowing the uninformed player to infer type. In a **pooling equilibrium**, types choose the same signal, so it does not reveal which type acted. To assess a proposed signal pattern, check each type's incentive to keep its assigned signal and the uninformed player's optimal response to the resulting beliefs.

**Moral hazard** concerns a hidden action taken after an agreement. A worker's effort may affect output, while an employer can observe only output. A contract must make the desired action worthwhile even though it cannot be directly enforced. Chapter 9 works through the wage calculation. The distinction to remember is that adverse selection is about hidden characteristics, while moral hazard is about hidden actions.

> **Try it.** In the PS4 game, let $\mu=3/4$. Can $x=0$ be an equilibrium?
>
> **Answer.** If $x=0$, player 2 uses $HT$, so $r=\mu=3/4$. Player 1 prefers matching with $h_1$ because $r>1/2$. Thus $x=0$ fails the best-response check.

## 9. Mechanism design

> How can an outcome be designed so that people want to reveal private information honestly?

**Course references.** Course notes Chapter 8, especially sections 8.4-8.9; December 10 final review notes.

### Build the language of a mechanism

A **mechanism** specifies which messages each participant may send and how those messages determine an outcome. Write $M=((M_i),g)$, where $M_i$ is player $i$'s message set and $g$ is the outcome rule. A **direct mechanism** asks each participant to report a type. Participants still choose their messages strategically, so a direct format alone does not guarantee truth.

A direct mechanism is **Bayesian incentive compatible (BIC)** if each type maximizes expected payoff by reporting truthfully, given their beliefs and truthful reports by others. It is **dominant strategy incentive compatible (DSIC)** if truth is optimal for each type against every possible report by others. DSIC implies BIC because doing best against every report also does best on average. **Individual rationality (IR)** means participants prefer taking part to their outside option. For ex ante IR, compare expected utility before learning your type. For interim IR, compare expected utility conditional on your own type. For ex post IR, check participation at every realized type profile.

The **revelation principle** says that if an outcome rule can be implemented as a pure-strategy BNE in some mechanism, there is a direct BIC mechanism that implements the same outcome when participants report their true types. The construction asks each type to report what type they are, then uses the message that this type would have sent in the original equilibrium. If $\hat\theta$ is the reported type profile and $\sigma^*$ gives the original equilibrium messages, write $g_D(\hat\theta)=g(\sigma^*(\hat\theta))$. A false report would send the message used by another type in the original equilibrium. Truth is optimal because the original equilibrium already checks that deviation. Under truthful reports, the new mechanism reproduces the original outcome on the support of the prior. The dominant-strategy version applies the same logic to DSIC. For deterministic implementation in dominant strategies, an outcome rule is implementable exactly when its direct mechanism is DSIC.

For finite values and quasilinear utility $u q-t$, DSIC imposes **monotonicity**: higher-value types must receive weakly higher quantities. In this one-dimensional model, monotonicity and the adjacent payment bounds together are sufficient as well as necessary. For adjacent types with values $u_k<u_{k+1}$, quantities $q_k,q_{k+1}$ and transfers $t_k,t_{k+1}$, incentive compatibility also requires

$$u_k(q_{k+1}-q_k)\le t_{k+1}-t_k\le u_{k+1}(q_{k+1}-q_k).$$

The lower bound stops the lower-value type from pretending to be higher. The upper bound stops the higher-value type from pretending to be lower.

### Worked example: hidden-value monopoly screening

A seller's marginal cost is $c=2$. There is one buyer whose value is either low, $u_L=3$, or high, $u_H=6$. If the value is known, the seller charges the buyer's value and sells one unit. With equal probabilities, expected profit under observable values is $\tfrac12(3-2)+\tfrac12(6-2)=2.5$.

When value is hidden, a single posted price must attract the types the seller wants. At price $3$, both types buy and per-sale profit is $3-2=1$. At price $6$, only the high type buys and per-sale profit is $6-2=4$. With equal probabilities, the expected profit from price $3$ is $1$, while price $6$ earns $\tfrac12(4)+\tfrac12(0)=2$. The course result is that the best direct BIC and IR mechanism earns the same as the best posted price. If the high type has probability $\lambda$, price $6$ is better than price $3$ when $4\lambda>1$, or $\lambda>1/4$.

### Worked example: moral hazard wages

An employer wants to induce high effort $H$. Low effort is denoted $L$. The worker’s outside option pays zero. Output is $8$ with probability $3/4$ under $H$ and $1/4$ under $L$, otherwise output is $0$. Effort $H$ costs the worker $1$, and $L$ costs $0$. The employer can condition a wage on output but cannot observe effort. Limited liability means wages cannot be negative. Let $w_H$ be the wage after output $8$, and $w_0$ the wage after output $0$.

#### Step 1. Make high effort privately worthwhile

The extra expected wage from choosing $H$ rather than $L$ is $(3/4-1/4)w_H+(1/4-3/4)w_0=\tfrac12(w_H-w_0)$. To cover the effort cost of $1$, require $\tfrac12(w_H-w_0)\ge1$, or $w_H-w_0\ge2$. This is the incentive constraint.

#### Step 2. Pay the cheapest wages that satisfy it

The employer wants to minimize expected wages while respecting limited liability $w_0\ge0$. Set $w_0=0$ and the incentive constraint binds at $w_H=2$. Under high effort, expected wages are $(3/4)(2)+(1/4)(0)=1.5$. The worker’s expected utility is $1.5-1=0.5$, so participation is worthwhile. Low effort would yield expected utility of $(1/4)(2)=0.5$ as well. The example uses the tie convention that the worker chooses high effort at equality.

#### Step 3. Compare employer profit

Expected output under high effort is $(3/4)(8)=6$. Profit is $6-1.5=4.5$. With observable effort, the employer could pay just enough to cover effort cost and earn $6-1=5$. Hidden effort costs the employer $0.5$ in additional wages, the worker's incentive rent.

### A dominant strategy in a second-price auction

In a sealed-bid second-price auction, the highest bidder wins but pays the second-highest bid. Suppose your value is $v$ and the highest rival bid is $b$. If you win, your payoff is $v-b$; if you lose, it is $0$.

If $b<v$, winning is worth $v-b>0$, so bidding below $v$ risks missing a profitable win. If $b>v$, winning gives $v-b<0$, so bidding above $v$ risks a loss. If $b=v$, you are indifferent between winning and losing. Therefore bidding $v$ is weakly dominant. “Weakly” means it is never worse than another bid and sometimes better, even if ties or some rival bids make you indifferent.

### Bilateral trade and feasibility limits

In Notes 8.9 the buyer values one unit at $u\in\{2,4\}$ and the seller’s cost is $c\in\{1,3\}$. Let $t(u,c)$ be the amount collected from the buyer and $r(u,c)$ the amount paid to the seller. Efficiency says to trade when $u>c$. A no-deficit mechanism requires $t(u,c)\ge r(u,c)$ at every pair.

1. At $(2,1)$, trade occurs and buyer participation requires $t(2,1)\le 2$. At $(4,1)$, the buyer could report 2 and still get the good. Truthful reporting requires $t(4,1)\le t(2,1)\le 2$.
2. At $(4,3)$, trade occurs and seller participation requires $r(4,3)\ge 3$. At $(4,1)$, the seller could report cost 3 and still sell. Truthful reporting requires $r(4,1)\ge r(4,3)\ge 3$.
3. At $(4,1)$ the mechanism collects at most 2 and must pay out at least 3. This contradicts no deficit. Efficiency, DSIC, ex post participation, and no deficit cannot all hold in this example.

> **Try it.** In the moral-hazard example, what minimum difference between the high-output and low-output wages makes high effort worthwhile?
>
> **Answer.** $w_H-w_0=2$ at the least-cost contract. The probability of high output rises by $1/2$ under high effort, so the expected extra wage is $\tfrac12(w_H-w_0)=1$, exactly the effort cost.

## 10. Price discrimination and two-part tariffs

> How should a seller set a fee, a per-unit price, and a quantity cap when buyers have different values?

**Course references.** Problem Set 4, part 3; December 10 final review notes.

### Translate the demand into buyer surplus

There are $40$ low-value buyers with demand $D_L(p)=10-p$ and $20$ high-value buyers with demand $D_H(p)=14-p$. Marginal cost is $MC=4$. A two-part tariff $(A,p,\bar q)$ has a fixed fee $A$, per-unit price $p$, and maximum quantity $\bar q$. Demand can also be written $D_i(p)=a_i-p$, where $a_L=10$ and $a_H=14$.

When a buyer purchases $x$ units, the area under inverse demand gives their total willingness to pay, $V_i(x)=a_i x-x^2/2$. There are three amounts to track:

| Amount | Formula | What it measures |
| --- | --- | --- |
| Buyer utility | $U_i=V_i(x)-px-A$ | Value left after the unit charges and fee |
| Seller profit per buyer | $A+(p-4)x$ | Fee plus the markup on every unit |
| Total gains from trade | $W_i(x)=V_i(x)-4x$ | Buyer utility plus seller profit |

The buyer picks $x=\min\{\bar q,\max\{a_i-p,0\}\}$ on a plan and can always decline for utility zero. At $p=4$, gross consumer surplus before the fee happens to equal $W_i(x)=(a_i-4)x-x^2/2$. At other prices use $V_i(x)-px$ to find what the buyer will pay to join. Below, the intended plan wins when a buyer is exactly indifferent.

### First-degree discrimination

If the seller can identify each buyer's type, the seller can capture that type's entire surplus. Set $p=MC=4$, then solve $a_i-x_i=4$ to find each efficient quantity: $x_L=6$ and $x_H=10$. Cap each buyer at that amount and set $A_i=W_i(x_i)$. Each buyer receives utility zero and all profit comes from the fee.

For low types, $W_L(6)=6(6)-6^2/2=36-18=18$. For high types, $W_H(10)=10(10)-10^2/2=100-50=50$. Thus the tariffs are $(18,4,6)$ and $(50,4,10)$. Total profit is $40(18)+20(50)=720+1000=1720$.

### Pooling tariff: give everyone the same offer

Pooling uses one offer for both types. The low type has less willingness to pay, so its participation constraint limits the fixed fee. The buyers face the same price and cap and may purchase different amounts. In the solution both buy their uncapped demands, so the high type buys four more units than the low type.

#### Step 1. Describe both quantities and the fee

Consider $4\le p\le10$ with a cap that allows both types to buy their uncapped demands. Let $x=10-p$ be the low type’s quantity. The high type wants $x+4$, and $0\le x\le6$. Set the fixed fee equal to the low type’s surplus before the fee. Using $V_L(x)=10x-x^2/2$ and $p=10-x$ gives $A=V_L(x)-px=10x-x^2/2-(10-x)x=x^2/2$.

#### Step 2. Add profit from both groups

Each unit sold contributes $p-4=6-x$ above marginal cost. There are $40x+20(x+4)=60x+80$ units sold. The fixed fee is collected from all $60$ buyers. Hence

$$\Pi(x)=60A+(6-x)(60x+80)=480+280x-30x^2.$$

#### Step 3. Choose the quantity that maximizes profit

Differentiate: $\Pi'(x)=280-60x$. Setting this equal to zero gives $x=14/3$. Then $p=10-14/3=16/3$, the cap is $x+4=26/3$, and the fee is

$$A=\frac12(14/3)^2=\frac{98}{9}.$$

The pooling tariff is $(98/9,16/3,26/3)$ and profit is $\Pi(14/3)=3400/3\approx1133.33$. The low type receives zero utility. The high type receives $\tfrac12(26/3)^2-98/9=80/3>0$, so both types accept.

#### Step 4. Check the other pricing cases

If both types buy the same quantity, the low type limits the total payment; profit is at most $60W_L(6)=1080$. If $p<4$ and high types buy more, their additional units lose money. Capping at the low type’s quantity removes that loss. If $p\ge4$ and high types buy more, expanding the cap until high types reach their uncapped demand weakly raises profit. Finally, serving only high types gives at most $20W_H(10)=1000$. The interior pooling offer beats both bounds.

### Second-degree discrimination: offer a menu

The seller cannot see type, so each buyer chooses between two tariffs. Write $x_L,x_H$ for quantities and $A_L,A_H$ for fees. At $p=4$, the per-unit margin is zero. The seller uses the fee to collect surplus while making sure each type selects the intended plan.

#### Step 1. Write the participation and self-selection constraints

Participation requires each type’s intended utility to be at least zero. Self-selection requires each type’s intended utility to be at least what they could get by choosing the other plan and optimizing their purchases.

To find an upper bound on profit over all menus, let $U_L,U_H$ denote the utilities each type actually receives. The high type could pick the low plan and purchase exactly $x_L$, the same quantity as a low type. Therefore $U_H\ge U_L+4x_L$: the extra $4x_L$ is the difference in valuations of the same bundle. Also $U_L\ge0$.

The seller gets $W_i(x_i)-U_i$ from each type. The bound uses the smallest utilities the two inequalities allow, $U_L=0$ and $U_H=4x_L$. The $4x_L$ is the high type’s information rent. After solving for quantities, we still have to find a menu that achieves this bound.

#### Step 2. Choose quantities to maximize profit

Using this utility bound for $40$ low types and $20$ high types gives

$$\Pi\le40W_L(x_L)+20W_H(x_H)-80x_L.$$

The high type's quantity is efficient because it only contributes through $W_H(x_H)$, so $W'_H(x_H)=10-x_H=0$ and $x_H=10$. The low type's first-order condition is $40W'_L(x_L)-80=0$. Since $W'_L(x_L)=6-x_L$, $40(6-x_L)=80$, giving $x_L=4$. The low quantity is below its efficient quantity of $6$ because reducing it also reduces the information rent paid to the high type.

#### Step 3. Set fees and check what each type chooses

Set $p=4$ in both plans and cap quantities at $x_L=4$ and $x_H=10$. To collect all surplus from a low type, set $A_L=W_L(4)=24-8=16$. To leave a high type with rent $4(4)=16$, set $A_H=W_H(10)-16=50-16=34$.

| Buyer | Low plan $(16,4,4)$ | High plan $(34,4,10)$ | Decline |
| --- | --- | --- | --- |
| Low | Buys 4, utility $16-16=0$ | Buys 6, utility $18-34=-16$ | Utility $0$ |
| High | Buys 4, utility $32-16=16$ | Buys 10, utility $50-34=16$ | Utility $0$ |

The low buyer on the high plan stops at 6 because its demand at price 4 is 6. The cap tells us the most a customer can buy. This menu needs both ties to resolve as intended: the low type accepts its plan and the high type picks the high plan. The menu earns $40(16)+20(34)=1320$, achieving the upper bound. With both unit prices at cost, the quantity caps and fees give the two types different reasons to choose their assigned plans.

### Is buying information worth its price?

With observed types, first-degree discrimination earns $1720$. Without information, the optimal menu earns $1320$. The maximum fee $f$ worth paying for information solves $1720-f\ge1320$, so $f\le400$. The seller buys information if $f<400$, declines if $f>400$, and is indifferent at $f=400$.

> **Try it.** Why does the low type buy $x_L=4$ under the second-degree menu instead of its efficient $x=6$?
>
> **Answer.** The high type's incentive constraint leaves it an information rent of $4x_L$. A lower low-type quantity reduces this rent. The seller balances that saving against the profit lost by distorting the low type's quantity below its efficient level.

## Exam-day checklist and course files

### Solve from a blank page

| Problem type | First thing to write | Last thing to check |
| --- | --- | --- |
| Preferences and risk | The ranking rule or list of lottery outcomes and probabilities | The definition or axiom you used, and whether the answer is in utility units or dollars |
| Normal-form equilibrium | Available strategies and payoff order | Pure equilibria have two best-response marks in the same cell. Mark all ties. |
| Sequential equilibrium | Who moves when and what each person observes | A complete contingent plan, including actions after histories that never occur |
| Cournot and welfare | Firm profit as price times own output minus own cost | $Q=\sum_i q_i$, nonnegative best responses, and the efficient benchmark used for DWL |
| Collusion | The stream for staying and the stream for deviating | The first punishment payoff is in the next period, and the punishment is credible |
| Bayesian equilibrium | The type draw and actions available to each type | The matrix uses ex ante payoffs, and type-by-type checks use interim beliefs |
| Mechanism or tariff | Utility from every relevant report or contract and the outside option | Participation, incentive compatibility, and profit after costs |

### Symbols you may want to look up

| Symbol | Read it as |
| --- | --- |
| $x\succeq y$ and $x\succ y$ | $x$ is at least as good as $y$, and $x$ is strictly better than $y$, respectively |
| $p$ and $P(Q)$ | A price, and the price demanded by the market for a given total quantity $Q$ |
| $q_i$ and $Q_{-i}$ | Firm $i$’s output, and everyone else’s combined output |
| $C$, $MC$, $CS$, $PS$, $TS$, $DWL$ | Cost, marginal cost, consumer surplus, producer surplus, total surplus, deadweight loss |
| $\pi$ and $\delta$ or $\beta$ | Profit, and the discount factor for future payoffs |
| $\theta_i$ and $\rho$ | Player $i$’s private type, and the shared probability distribution over type profiles |
| $A$, $p$, and $\bar q$ in a tariff | Entry fee, unit price, and maximum quantity the buyer may purchase |

### Course files

- [Course notes, Chapters 1-8](Course_Notes/Course_Notes_5030_Chapters_1-8.pdf), [syllabus](../Course_Info/Syllabus%20Economics%20511_26-1.pdf), and [December 10 review notes](Review_Session/econ5030_final_review_session_2026-12-10.pdf).
- Problem sets and keys [PS1](Problem_Sets/ProblemSet1/), [PS2](Problem_Sets/ProblemSet2/), [PS3](Problem_Sets/ProblemSet3/), and [PS4](Problem_Sets/ProblemSet4/).
- [2026 midterm](Midterm/Midterm%205030%202026.pdf), [handwritten answer key](Midterm/Answer_Key.pdf), and [midterm study guide](Midterm/ECON5030_Midterm_Study_Guide.pdf).
- [Practice problems](Practice/Practice_Problems.md) and [worked solutions](Practice/Practice_Solutions.md).
