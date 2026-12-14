# ECON 5030 Final Study Guide

Microeconomic Analysis, Fall 2026 (Prof. Jason Lepore).

Sources: `Course_Info/Course_Notes_5030_Chapters_1-8.pdf` (chapters and sections cited as "Notes x.y"),
Problem Sets 1-4 with their solution keys, the 2026 midterm and answer key, your midterm topics notes,
your handwritten notes from the Dec 10 final review session (`Review_Session/`), and the syllabus.
Canvas was checked directly on Dec 13: the course has no announcements and no final exam
materials beyond the syllabus, problem sets and midterm (see
[Announcements/announcements.md](Announcements/announcements.md)).

## What the sources say the final covers

- Syllabus: "40% Final Exam (Comprehensive)".
- Your review-session notes (12/10/2026, "class overview & exam topics"). Items marked exam:
  - Bayesian game: "put in normal form and analyze it; write form, game matrix, dots, NE" (refers to PS4).
  - "market games, cournot, collusion, revelation principle (mechanism design)".
  - "competition, production (inefficiency), first welfare theorem"; "implication of efficiency (equity) w/ perfect competition".
  - "first degree price discrimination"; "quantity only matters when separating consumers".
  - "pre-midterm: Study the midterm". The notes also recap preferences, choice under risk, normal form and solution concepts, SPNE, and repeated games.
- The review-session notes are your own notes, not an official topic list. Nothing else found states the final's topics.

| Priority | Topic | Main sources |
| --- | --- | --- |
| Marked "exam" | Bayesian games: normal form and BNE | Notes 7.3-7.4; PS4 part 4 |
| Marked "exam" | Market games, Cournot, collusion | Notes 4.4-4.7, 6.4, 6.7; PS3; PS4 part 2; midterm Q3 |
| Marked "exam" | Revelation principle / mechanism design | Notes Ch 8 |
| Marked "exam" | Competition, production inefficiency, first welfare theorem | Notes 4.7, 5.2 |
| Marked "exam" | First-degree price discrimination | PS4 part 3 |
| "Study the midterm" | Preferences, normal form by timing, IDSDS, NE and mixed NE, SPNE | Notes Ch 2-3; PS1, PS2; midterm Q1-Q2 |

---

## 1. Preferences and utility (Notes 2.1-2.2; PS1; midterm Q1)

**Definitions.**
- **Complete:** for all $x, y \in X$, $x \succeq y$ or $y \succeq x$.
- **Transitive:** $x \succeq y$ and $y \succeq z$ imply $x \succeq z$.
- **Utility representation:** $u: X \to \mathbb{R}$ with $x \succeq y \iff u(x) \ge u(y)$.
- **Continuous preferences:** the sets $\{y : y \succeq x\}$ and $\{y : x \succeq y\}$ are closed.
- **Optimal choice set:** $C(X, \succeq) = \arg\max_{x\in X} u(x)$.

**Results (review-session notes and midterm topics).**
- Complete and transitive, and $S$ finite: an optimal choice exists and a utility representation exists.
- On $X \subseteq \mathbb{R}^L$, continuity is also needed. Lexicographic preferences are complete and transitive but have no utility representation (PS1 3.b).

**Worked example: lexicographic preferences (midterm Q1).** $X = [0,1]^2$; $x \succ x'$ if $x_1 > x_1'$, or if $x_1 = x_1'$ and $x_2 > x_2'$.
1. *Complete:* for any $x, y$, either $x_1 > y_1$, $y_1 > x_1$, or $x_1 = y_1$ with $x_2 > y_2$, $x_2 < y_2$ or $x_2 = y_2$. Every pair is ranked.
2. *Transitive:* check cases. If $x_1 > y_1$ or $y_1 > z_1$, then $x_1 > z_1$; if $x_1 = y_1 = z_1$, then $x_2 \ge y_2 \ge z_2$.
3. *Representation:* none, because continuity fails. $x^n = (1/n, 0) \succ y = (0,1)$ for all $n$, but $x^n \to (0,0)$ and $y \succ (0,0)$.

**Method for definition questions.** State the definition exactly, then check each pair (completeness) or triple (transitivity) by cases. For non-existence, give a counterexample sequence that violates continuity.

## 2. Choice under risk (Notes 2.4-2.5)

- Lotteries $L = (p_1, \dots, p_n)$ over outcomes $\{1, \dots, n\}$.
- With completeness, transitivity and continuity on lotteries, preferences have a utility representation $U(L)$.
- **Expected utility** is the special case $U(L) = \sum_k p_k u(k)$. It needs the **independence axiom**: $L \succeq L'$ implies $\alpha L + (1-\alpha)L'' \succeq \alpha L' + (1-\alpha)L''$ for all $\alpha \in (0,1]$ and all $L''$.

## 3. Normal form, timing, and solution concepts (Notes 3.1-3.13; PS2; midterm Q2)

**Normal form** $G = (N, (S_i), (u_i))$: players, strategies, and payoffs.

**Strategies depend on timing.**
- *Simultaneous:* strategies are actions.
- *Sequential (player 2 observes player 1):* player 2's strategy is a complete contingent plan, one action for each action of player 1. With two actions each, $S_2$ has $2^2 = 4$ strategies.

**Solution concepts.**
- **Dominant strategy:** at least as good against every strategy of the others. Often none exists.
- **Strictly dominated:** some other strategy gives strictly more against every profile of the others. **IDSDS / rationalizable (RAT):** delete strictly dominated strategies repeatedly. The set is usually large but always exists.
- **Nash equilibrium:** each player's strategy is a best response to the others. $NE \subseteq RAT$.
- **Mixed NE:** each player randomizes so that every action played with positive probability is a best response (indifference).
- **SPNE:** a NE of the normal form that induces a NE in every subgame. It is an equilibrium refinement that eliminates NE based on incredible threats.

**Worked example: midterm Q2.** Actions $a_1, b_1$ and $c_2, d_2$. Payoffs $(u_1, u_2)$: $(a_1,c_2) = (0,5)$, $(a_1,d_2) = (20,0)$, $(b_1,c_2) = (4,0)$, $(b_1,d_2) = (0,10)$.

*Sequential (player 1 first):* $S_1 = \{a_1, b_1\}$, $S_2 = \{c_2c_2, c_2d_2, d_2c_2, d_2d_2\}$ (response to $a_1$, then to $b_1$).

| | $c_2c_2$ | $c_2d_2$ | $d_2c_2$ | $d_2d_2$ |
| --- | --- | --- | --- | --- |
| $a_1$ | (0, 5) | (0, 5) | (20, 0) | (20, 0) |
| $b_1$ | (4, 0) | (0, 10) | (4, 0) | (0, 10) |

The handwritten answer key marks $(b_1, c_2d_2)$ with payoffs $(0, 10)$ as a NE and marks $d_2c_2$ as eliminated. $(b_1, c_2d_2)$ is Pareto optimal.

*Simultaneous:*

| | $c_2$ | $d_2$ |
| --- | --- | --- |
| $a_1$ | (0, 5) | (20, 0) |
| $b_1$ | (4, 0) | (0, 10) |

No pure NE and nothing to delete. Let $\mu_1 = \Pr(a_1)$ and $\mu_2 = \Pr(c_2)$. Indifference:
$5\mu_1 = 10(1-\mu_1) \Rightarrow \mu_1 = 2/3$; $20(1-\mu_2) = 4\mu_2 \Rightarrow \mu_2 = 5/6$.

**Pareto efficiency:** an outcome is Pareto optimal if no other outcome makes one player better off without making another worse off.

## 4. Market games, efficiency and equity (Notes Ch 4; midterm topics)

- **Consumers:** $CS = WTP - price$. **Producers:** $PS = price - WTS$. $TS = CS + PS$ evaluates welfare in market games.
- **Pure exchange:** efficiency holds unless there are transaction costs or information problems (notes on midterm topics; review).
- **Production:** firms with market power restrict output. This causes underproduction (Notes 4.7).
- **NE is generally not efficient or equitable.** Equity needs a stated criterion (Notes 4.2 mentions Rawls maximin and minimizing payoff differences).
- **Midterm Q3 twist:** if firms are *endowed* with $q^c$ instead of producing it (willingness to sell $\le 2q^c$), every mutually beneficial exchange occurs, so there is no DWL (answer key 3.7). Production decisions are what create the inefficiency.

## 5. Cournot (Notes 4.7; PS3 1-3; midterm Q3)

**Normal form:** players are the $n$ firms; strategies are quantities $q_i \ge 0$; payoffs are profits $\pi_i = P(Q)q_i - C(q_i)$.

**Steps:** write profits; take FOCs to get best responses; use symmetry; solve; compute $Q$, $p$, profits, $CS$, $PS$, $TS$, $DWL$; graph demand, supply (sum of MC), and the Cournot and efficient points.

**FOC:** $P(Q) + q_iP'(Q) = C'(q_i)$, so $P(Q) > C'(q_i)$: price exceeds marginal cost. Output is below the efficient level.

**Worked: midterm Q3.** $P(Q) = 20 - Q$, $C(q_i) = q_i^2$.
1. $\pi_i = (20 - q_1 - q_2)q_i - q_i^2$.
2. FOC: $20 - 2q_i - q_j - 2q_i = 0 \Rightarrow r_i(q_j) = (20 - q_j)/4$.
3. Symmetry: $4q^c = 20 - q^c \Rightarrow q^c = 4$, $Q^c = 8$, $p^c = 12$.
4. $CS = \tfrac12(20-12)(8) = 32$; $PS = (12-8)(8) + \tfrac12 8^2 = 64$; $TS = 96$; $DWL = \tfrac12(4)(2) = 4$.
5. Perfect competition: $CS^* = PS^* = 50$. Consumers are better off and producers worse off under competition, and total surplus is higher.

**PS3 formulas.** $P = 200 - Q$, $C = cq_i^2/2$. Duopoly: $BR_i = (200 - q_j)/(2+c)$, $q^c = 200/(3+c)$. $n$ firms: $q^c = 200/(n+1+c)$, $Q^c = 200n/(n+1+c)$.

**Linear constant-cost case (Notes 4.7.4).** $P = a - bQ$, $MC = c$:
$$Q^C(n) = \frac{n(a-c)}{b(n+1)}, \quad P^C(n) = c + \frac{a-c}{n+1}, \quad DWL = \frac{(a-c)^2}{2b(n+1)^2}.$$
As $n \to \infty$, price approaches $c$ and DWL approaches 0.

**Product differentiation (PS3 3).** $P_1 = 18 - q_1 - \gamma q_2$, no costs: $q_i(\gamma) = 18/(2+\gamma)$, $p_i = 18/(2+\gamma)$. A larger $\gamma$ (closer substitutes) means lower prices and profits.

**Bertrand with increasing marginal cost (PS3 4).** No pure NE exists; the mixed NE has support about $[6.60, 10]$ with expected profit about 21.8. The midterm topics notes say "there will NOT be an example on the Bertrand model" for the *midterm*. The review-session notes do not list Bertrand as a final topic.

## 6. Competition and the first welfare theorem (Notes 5.1-5.2)

- **Pareto efficient:** no feasible alternative makes at least one person better off without making anyone worse off. Efficiency is not equality or fairness.
- **Competitive equilibrium:** prices and feasible choices such that each firm maximizes profit, each consumer maximizes preferences over the budget set, and markets clear.
- **First welfare theorem (Theorem 5.1):** if preferences are continuous and locally nonsatiated, every competitive equilibrium allocation is Pareto efficient.
  - *Proof idea:* suppose a feasible Pareto improvement exists. A strictly better bundle costs more than income; a weakly better bundle costs at least income. Summing gives $p\cdot\sum x_i' > p\cdot\sum \omega_i + \sum p\cdot y_j$. Feasibility and profit maximization give the reverse inequality, a contradiction.
- **Second welfare theorem:** under convexity, any Pareto efficient allocation can be supported as a competitive equilibrium with lump-sum transfers.
- **Market failures:** market power, externalities, public goods, missing markets, adverse selection, moral hazard.
- Review-session notes: "implication of efficiency (equity) w/ perfect competition".

## 7. Repeated games and collusion (Notes Ch 6; PS4 part 2)

**Setup.** Stage game repeated for $t = 0, 1, 2, \dots$ with perfect monitoring. History $h_t = (a_0, \dots, a_{t-1})$.
A strategy is $\sigma_i: H \to A_i$. Discounted payoff $U_i(\sigma) = \sum_{t\ge0}\delta^t u_i(a_t(\sigma))$. A constant payoff $x$ has present value $x/(1-\delta)$.
**SPNE:** NE in every continuation game. **One-shot deviation principle:** it is enough to check that no player gains by changing only the current action after any history.

**Grim trigger in the repeated Prisoner's Dilemma** (Notes 6.4): payoffs $(Q,Q) = 3$, deviation $5$, punishment $(F,F) = 1$.
$$\frac{3}{1-\delta} \ge 5 + \frac{\delta\cdot 1}{1-\delta} \iff \delta \ge \tfrac12.$$
With finite known repetition, the unique SPNE is defection in every period (backward induction).

**General collusion condition** (PS4 key):
$$\frac{\pi_C}{1-\beta} \ge \pi_D + \frac{\beta \pi_N}{1-\beta} \iff \beta \ge \beta^* = \frac{\pi_D - \pi_C}{\pi_D - \pi_N}.$$
$\pi_C$ is the collusive per-period profit, $\pi_D$ the one-period deviation profit, and $\pi_N$ the static Nash (punishment) profit.

**Worked: PS4 1.a-b.** Cournot, $P = 20 - Q$, $MC = 2$.
- $n = 2$: monopoly $Q^M = 9$, $P^M = 11$. Split: $q_C = 4.5$. Deviation best response $q_D = 27/4$; $q_N = 6$. $(\pi_C, \pi_D, \pi_N) = (81/2, 729/16, 36)$. $\beta^* = 9/17$.
- General $n$: $q_C = 9/n$, $q_D = [18 - 9(n-1)/n]/2$, $\pi_C = 81/n$, $\pi_D = 81(n+1)^2/(4n^2)$, $\pi_N = 324/(n+1)^2$,
$$\beta^* = \frac{(n+1)^2}{n^2 + 6n + 1}.$$
Cournot Nash reversion is a credible punishment.

**Repeated Bertrand** (Notes 6.7): grim trigger sustains monopoly pricing iff $\delta \ge 1/2$.

**Folk theorem with Nash reversion (Theorem 6.9):** any feasible payoff vector strictly above the stage-game NE payoffs for every player is an SPNE payoff for $\delta$ close enough to 1.

**Entry** (Notes 6.8): collusion needs internal stability (no incumbent deviates) and external stability (no entry). In the entry-then-Cournot example, entry can be privately profitable but reduce total surplus.

## 8. Incomplete information and Bayesian games (Notes Ch 7; PS4 part 4)

**Lemons (Notes 7.2):** high quality worth 10,000 to buyers and 8,000 to sellers; low quality 4,000 and 3,000. With a 50-50 belief, buyers pay at most 7,000, so high-quality sellers exit. Adverse selection makes the outcome inefficient.

**Formal Bayesian game:** players $N$, actions $(A_i)$, types $(\Theta_i)$, common prior $\rho$, payoffs $u_i(a;\theta)$.
A pure strategy is $s_i: \Theta_i \to A_i$. With $k$ types and $r$ actions there are $r^k$ pure strategies.
- **Ex ante payoff:** average over all type profiles with the prior.
- **Interim payoff:** after observing own type, average over others' types with conditional beliefs.
- **BNE:** for every player and every positive-probability type, the prescribed action maximizes interim expected payoff given the others' strategies. A NE of the ex ante normal form corresponds to a BNE.

**Worked: PS4 part 4** (the review notes say to put a Bayesian game in normal form and analyze it, as in PS4).
Player 1 actions $h_1, t_1$; player 2 actions $h_2, t_2$; player 2 type $\theta_2 \in \{1,2\}$ with $\Pr(\theta_2 = 1) = \mu$.
Player 1 gets 4 when actions match and 1 otherwise. Type 1 of player 2 gets 2 when actions differ; type 2 gets 2 when they match.

*Normal form:* $S_1 = \{h_1, t_1\}$, $S_2 = \{HH, HT, TH, TT\}$ (action for type 1, then type 2).

| | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | $(4,\ 2(1-\mu))$ | $(1+3\mu,\ 0)$ | $(4-3\mu,\ 2)$ | $(1,\ 2\mu)$ |
| $t_1$ | $(1,\ 2\mu)$ | $(4-3\mu,\ 2)$ | $(1+3\mu,\ 0)$ | $(4,\ 2(1-\mu))$ |

*Analysis (key 2.14):* let $x = \Pr(h_1)$, $y, z$ = type 1 and type 2 probabilities of $h_2$, $r = \mu y + (1-\mu)z$.
- $u_1(h_1) - u_1(t_1) = 3(2r-1)$.
- Type 1's $h_2$-minus-$t_2$ difference is $2(1-2x)$; type 2's is $2(2x-1)$. For $0 < \mu < 1$, player 2 best responds with $HT$ if $x < 1/2$, $TH$ if $x > 1/2$, and any mix at $x = 1/2$.
- Equilibria: $\mu = 0$: $(x,z) = (0,0), (1,1), (1/2, 1/2)$, $y$ arbitrary. $0 < \mu < 1/2$: $(t_1, HT)$, $(h_1, TH)$, and $x = 1/2$ with $r = 1/2$. $\mu = 1/2$: $HT$ if $x < 1/2$, $TH$ if $x > 1/2$, $y+z = 1$ if $x = 1/2$. $1/2 < \mu < 1$: $x = 1/2$ with $r = 1/2$. $\mu = 1$: $(x,y) = (1/2, 1/2)$, $z$ arbitrary.

**Other worked examples in the notes.**
- PD with selfish/social types (7.3): the unique BNE is $FQ$ for $0 < \lambda < 1$.
- Coordination with private preferences (7.4.6): "play your type" is a BNE iff $1/3 \le \lambda \le 2/3$.

## 9. Mechanism design (Notes Ch 8)

- **Mechanism:** $M = ((M_i), g)$, message sets and an outcome rule. It induces a Bayesian game.
- **Direct mechanism:** messages are reported types.
- **BIC:** truth is optimal given beliefs and truthful reports by others. **DSIC:** truth is optimal against every report by others. DSIC implies BIC.
- **Participation (IR):** ex ante, interim, or ex post, depending on timing.
- **Revelation principle (Theorem 8.4):** if $f$ is implemented in a pure BNE of some mechanism, a direct BIC mechanism produces $f$ under truthful reporting. Construction: $g_D(\hat\theta) = g(\sigma^*(\hat\theta))$. Dominant-strategy version: Theorem 8.5.
- **Implementation (Theorem 8.6):** $f$ is implementable in dominant strategies iff its direct mechanism is DSIC.
- **Monotonicity (Theorem 8.7):** for finite types and quasilinear utility, DSIC iff $q_1 \le \dots \le q_K$ and $u_k(q_{k+1}-q_k) \le t_{k+1}-t_k \le u_{k+1}(q_{k+1}-q_k)$.
- **Monopoly screening (8.6):** $c = 2$, $u_L = 3$, $u_H = 6$. With observable values, expected profit is 2.5. With hidden values, the best posted price is 6, with expected profit 2; this is optimal among all direct BIC, IR mechanisms (Proposition 8.8). With $\Pr(u_H) = \lambda$, price 6 is better iff $\lambda > 1/4$.
- **Moral hazard (8.7):** output 8 or 0; $\Pr(Y=8\mid H) = 3/4$, $\Pr(Y=8\mid L) = 1/4$; effort costs 1 and 0; limited liability. IC: $w_H - w_0 \ge 2$. Optimal contract $(w_H, w_0) = (2, 0)$; worker rent $1/2$; employer profit $9/2$ (vs 5 with observable effort).
- **Second-price auction (8.8):** bidding one's value is weakly dominant.
- **Bilateral trade impossibility (8.11):** no direct mechanism is efficient, DSIC, ex post IR, and budget balanced at every profile. At $(u,c) = (4,1)$ the buyer pays at most 2 and the seller must receive at least 3.

## 10. Price discrimination and two-part tariffs (PS4 part 3)

Setup: $D_1(p) = 10 - p$ (40 type-1 consumers), $D_2(p) = 14 - p$ (20 type-2), $MC = 4$. Tariffs $(A, p, \bar q)$: lump-sum fee, per-unit charge, quantity limit.
Surplus: $W_i(x) = (a_i - 4)x - x^2/2$, $(a_L, a_H) = (10, 14)$.

| Case | Tariffs | Profit |
| --- | --- | --- |
| 1st degree | $(18, 4, 6)$ and $(50, 4, 10)$: $p = MC$, $\bar q$ = efficient quantity, $A$ = surplus | $1720$ |
| Pooling | $(98/9,\ 16/3,\ 26/3)$ | $3400/3 \approx 1133.3$ |
| 2nd degree | $(16, 4, 4)$ and $(34, 4, 10)$ | $1320$ |
| Information | buy information iff $f \le 1720 - 1320 = 400$ | |

**Method.**
1. First degree: set the per-unit price equal to MC, cap at each type's efficient quantity, and charge the full surplus as the fee.
2. Pooling: fee limited by the low type's surplus; optimize over the low type's quantity.
3. Second degree: low-type participation $U_L \ge 0$ and high-type self-selection $U_H \ge U_L + (a_H - a_L)\cdot(\text{information rent term})$. The low type's quantity is distorted down; the high type gets the efficient quantity and keeps an information rent.

Review-session note: "quantity only matters when separating consumers".

---

## Standard problem types (from PS and midterm)
1. Check completeness and transitivity; decide whether a utility representation exists (midterm Q1, PS1).
2. Write the normal form under given timing; build the matrix; IDSDS; find pure and mixed NE; find SPNE (PS2, midterm Q2).
3. Solve Cournot; compute best responses, equilibrium, surpluses, DWL; compare with competition (PS3, midterm Q3).
4. Find the critical discount factor for collusion (PS4 1).
5. Design first-degree, pooling and second-degree two-part tariffs (PS4 3).
6. Bayesian game: tree, strategies, ex ante normal form, BNE for all priors (PS4 4).
7. Definitions and results: first welfare theorem, revelation principle, BIC/DSIC (review-session notes).

## Common pitfalls
- Using actions as strategies in a sequential game. The second mover's strategy must specify a response to every action of the first mover.
- Forgetting mixed NE when no pure NE exists.
- Confusing $MC$ with $C(q)$: for $C(q_i) = q_i^2$, $MC = 2q_i$.
- Computing PS as a rectangle when costs rise with output.
- Using present-value formulas without $1/(1-\delta)$, or comparing one-period payoffs with discounted totals.
- In Bayesian games, listing actions instead of type-contingent strategies, or using interim instead of ex ante payoffs in the normal form.
- In second-degree tariffs, forgetting the information rent paid to the high type.

## Review files
- Course notes: `Final_Prep/Course_Notes/Course_Notes_5030_Chapters_1-8.pdf`
- Problem sets and keys: `Final_Prep/Problem_Sets/ProblemSet1` to `ProblemSet4` (PS4 key covers collusion, tariffs, Bayesian game)
- Midterm: `Final_Prep/Midterm/` (2026 midterm, answer key, midterm study guide, sample midterms)
- Review session: `Final_Prep/Review_Session/econ5030_final_review_session_2026-12-10.pdf`
- Self-made practice: `Practice/`

