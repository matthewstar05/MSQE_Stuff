# ECON 5030 Practice Solutions (self-made practice)

> Solutions to [Practice_Problems.md](Practice_Problems.md). Numbers were checked by direct computation.

## A. Preferences

- **A1.** Complete. For any $x, y$, either $x_1+x_2 \ge y_1+y_2$ or $y_1+y_2 \ge x_1+x_2$ (or both), so $x \succeq y$ or $y \succeq x$.
- **A2.** Transitive. $x \succeq y$ and $y \succeq z$ mean $x_1+x_2 \ge y_1+y_2 \ge z_1+z_2$, so $x \succeq z$.
- **A3.** $u(x) = x_1 + x_2$.
- **A4.** $C(X,\succeq) = \{(3,3)\}$, since the sum is at most 6 and equals 6 only there.

## B. Normal form, timing, NE

**B1.** $S_1 = \{U_1, D_1\}$, $S_2 = \{L_2, R_2\}$, payoffs as given.
Pure NE: $(U_1, L_2)$ and $(D_1, R_2)$.
Mixed: let $\alpha = \Pr(U_1)$, $\beta = \Pr(L_2)$. Player 1 is indifferent if $3\beta = 2(1-\beta)$, so $\beta = 2/5$. Player 2 is indifferent if $2\alpha = 3(1-\alpha)$, so $\alpha = 3/5$. Mixed NE: $(\alpha, \beta) = (3/5, 2/5)$.

**B2.** $S_1 = \{U_1, D_1\}$, $S_2 = \{L_2L_2,\ L_2R_2,\ R_2L_2,\ R_2R_2\}$ (response to $U_1$, then to $D_1$).

| | $L_2L_2$ | $L_2R_2$ | $R_2L_2$ | $R_2R_2$ |
| --- | --- | --- | --- | --- |
| $U_1$ | (3, 2) | (3, 2) | (0, 0) | (0, 0) |
| $D_1$ | (0, 0) | (2, 3) | (0, 0) | (2, 3) |

**B3.** Pure NE, checking best responses:
- $(U_1, L_2L_2)$: payoffs (3, 2). Player 1 gets 3; player 2's best response to $U_1$ gives 2.
- $(U_1, L_2R_2)$: payoffs (3, 2).
- $(D_1, L_2R_2)$: payoffs (2, 3).
- $(D_1, R_2R_2)$: payoffs (2, 3).

Subgame perfection: after $U_1$, player 2 must play $L_2$ (2 > 0); after $D_1$, player 2 must play $R_2$ (3 > 0). So player 2's SPNE strategy is $L_2R_2$. Player 1 then compares 3 ($U_1$) with 2 ($D_1$) and plays $U_1$.
**SPNE:** $(U_1, L_2R_2)$.
**NE with incredible threats:** $(D_1, L_2L_2)$ is *not* a NE (player 1 would deviate to $U_1$ and get 3). The NE $(D_1, R_2R_2)$ relies on player 2 playing $R_2$ after $U_1$, which is not a best response there, so it is not subgame perfect. $(U_1, L_2L_2)$ has player 2 playing $L_2$ after $D_1$, which is off the equilibrium path and not a best response, so it is not subgame perfect either.

## C. Cournot

- **C1.** Players: firms 1, 2, 3. Strategies: $q_i \ge 0$. Payoffs: $\pi_i = (100 - q_i - Q_{-i})q_i - 10q_i$.
- **C2.** FOC: $90 - 2q_i - Q_{-i} = 0$, so $BR_i = \max\{(90 - Q_{-i})/2,\ 0\}$.
- **C3.** Symmetry, $Q_{-i} = 2q^c$: $2q^c = (90 - 2q^c)/2 \Rightarrow 4q^c = 90 \Rightarrow q^c = 22.5$. $Q^c = 67.5$, $p^c = 32.5$, profit $(32.5-10)(22.5) = 506.25$.
- **C4.** $CS = \tfrac12(67.5)(67.5) = 2278.125$. $PS = 3 \times 506.25 = 1518.75$ (constant MC). $TS = 3796.875$. Efficient: $p = 10 \Rightarrow Q^* = 90$, $TS^* = \tfrac12(90)(90) = 4050$. $DWL = 4050 - 3796.875 = 253.125 = \tfrac12(22.5)(22.5)$.
- **C5.** Under competition $p = 10$, $CS^* = 4050$, $PS^* = 0$, and there is no DWL. Under Cournot, producers earn positive profit at consumers' expense and total surplus is lower. Cournot is inefficient; competition is efficient but gives producers nothing in this constant-cost case.

## D. Collusion

- **D1.** Monopoly: $\max (24-Q)Q \Rightarrow Q^M = 12$, $P^M = 18$. $q_C = 4$, $\pi_C = (18-6)\cdot 4 = 48$.
  Deviation: best response to rivals' $8$ is $q_D = (24 - 8)/2 = 8$, price $30 - 16 = 14$, $\pi_D = 8\cdot 8 = 64$.
  Cournot: $q_N = 24/4 = 6$, price 12, $\pi_N = 36$.
  $\beta^* = (\pi_D - \pi_C)/(\pi_D - \pi_N) = (64-48)/(64-36) = 16/28 = 4/7 \approx 0.571$.
  (PS4 key formula gives $(n+1)^2/(n^2+6n+1) = 16/28$ for $n=3$.)
- **D2.** Cournot Nash play is a stage-game NE, so after punishment starts no firm gains by deviating for one period. The one-shot deviation principle then gives credibility.

## E. Two-part tariffs

$W_L(x) = 6x - x^2/2$, $W_H(x) = 10x - x^2/2$.

- **E1.** $p = 2$, caps at efficient quantities 6 and 10, fees equal to surplus: $(18, 2, 6)$ for L and $(50, 2, 10)$ for H. Profit $30\cdot 18 + 10\cdot 50 = 1040$.
- **E2.** Let $x = 8 - p$ be L's quantity; H buys $x + 4$; $A = x^2/2$.
  $\Pi(x) = 30(6x - x^2/2) + 10\big[x^2/2 + (6-x)(x+4)\big] = 240 + 200x - 20x^2$.
  $\Pi' = 200 - 40x = 0 \Rightarrow x = 5$, $p = 3$, $A = 12.5$, cap $9$. Tariff $(12.5,\ 3,\ 9)$, profit $740$.
- **E3.** $\Pi \le 30 W_L(x_L) + 10 W_H(x_H) - 10\cdot 4\, x_L$. Set $x_H = 10$. FOC for $x_L$: $30(6 - x_L) = 40 \Rightarrow x_L = 14/3$.
  $A_L = W_L(14/3) = 154/9$; $A_H = 50 - 4\cdot(14/3) = 94/3$.
  Tariffs $(154/9,\ 2,\ 14/3)$ and $(94/3,\ 2,\ 10)$; profit $2480/3 \approx 826.67$.
- **E4.** $1040 - 2480/3 = 640/3 \approx 213.33$.

## F. Bayesian game

**F1.** Nature chooses $\theta_1 = a$ (probability $\lambda$) or $b$ ($1-\lambda$). Player 1 then chooses $A_1$ or $B_1$, and player 2 chooses $A_2$ or $B_2$ without knowing player 1's type, so player 2's four decision nodes are in one information set.

**F2.** $S_1 = \{AA, AB, BA, BB\}$ (action if type $a$, then if type $b$); $S_2 = \{A_2, B_2\}$. Ex ante payoffs:

| | $A_2$ | $B_2$ |
| --- | --- | --- |
| $AA$ | $(1+\lambda,\ 1+\lambda)$ | $(0, 0)$ |
| $AB$ | $(2\lambda,\ 2\lambda)$ | $(2-2\lambda,\ 2-2\lambda)$ |
| $BA$ | $(1-\lambda,\ 1-\lambda)$ | $(2\lambda,\ 2\lambda)$ |
| $BB$ | $(0, 0)$ | $(2-\lambda,\ 2-\lambda)$ |

Example: $AB$ against $A_2$ gives $\lambda\cdot 2 + (1-\lambda)\cdot 0 = 2\lambda$.

**F3.** Let $x = \Pr(A_2)$.
- Type $a$: $A_1$ gives $2x$, $B_1$ gives $1-x$. Prefers $A_1$ iff $x \ge 1/3$.
- Type $b$: $A_1$ gives $x$, $B_1$ gives $2(1-x)$. Prefers $B_1$ iff $x \le 2/3$.
- Player 2's payoffs depend on how often player 1 plays $A_1$. Write $y_a = \Pr(A_1\mid a)$, $y_b = \Pr(A_1\mid b)$. Then $A_2$ gives $2\lambda y_a + (1-\lambda)y_b$ and $B_2$ gives $\lambda(1-y_a) + 2(1-\lambda)(1-y_b)$.

Pooling pure BNE (all $\lambda$):
- $AA$ with $A_2$: against $x = 1$, both types prefer $A_1$. Player 2 then sees $A_1$ for sure and prefers $A_2$ ($1+\lambda > 0$).
- $BB$ with $B_2$: symmetric.

The separating strategy $AB$ is a best response only if $1/3 \le x \le 2/3$. Against $AB$, player 2 strictly prefers $A_2$ if $\lambda > 1/2$ and strictly prefers $B_2$ if $\lambda < 1/2$. So:
- $\lambda = 1/2$: $AB$ with any $x \in [1/3, 2/3]$ is a BNE.
- $\lambda \ne 1/2$: no pure separating BNE. There is a BNE in which one type mixes:
  - $\lambda < 1/2$: type $a$ plays $A_1$; type $b$ plays $A_1$ with probability $y_b = (1-2\lambda)/(1-\lambda)$ (so player 2 is indifferent); player 2 plays $A_2$ with probability $x = 2/3$ (so type $b$ is indifferent, and type $a$ prefers $A_1$). For $\lambda = 0.3$, $y_b \approx 0.571$.
  - $\lambda > 1/2$: type $b$ plays $B_1$; type $a$ plays $A_1$ with probability $y_a = (2\lambda-1)/\lambda$; player 2 plays $A_2$ with probability $x = 1/3$. For $\lambda = 0.7$, $y_a \approx 0.571$.

These equilibria were checked by enumerating Nash equilibria of the ex ante normal form numerically for $\lambda = 0.3, 0.5, 0.7$.

## G. Short definitions

- **G1.** *First welfare theorem (Notes 5.1):* if preferences are continuous and locally nonsatiated, every competitive equilibrium allocation is Pareto efficient. Proof: suppose a feasible $(x', y')$ makes everyone weakly better off and someone strictly better off. Strictly better bundles cost more than income; weakly better bundles cost at least income (continuity and local nonsatiation). Summing: $p\cdot\sum x_i' > p\cdot\sum\omega_i + \sum p\cdot y_j$. Feasibility of $(x', y')$ and profit maximization give $p\cdot\sum x_i' \le p\cdot\sum\omega_i + \sum p\cdot y_j$, a contradiction.
- **G2.** *Revelation principle (Theorem 8.4):* if $f$ is implemented in a pure-strategy BNE of some mechanism, there is a direct BIC mechanism that produces $f(\theta)$ under truthful reporting. Construction: the direct mechanism asks for type reports, maps each report to the message that type would send in the original equilibrium, and applies the original outcome rule: $g_D(\hat\theta) = g(\sigma^*(\hat\theta))$. A false report reproduces a deviation available in the original mechanism, which was not profitable.
- **G3.** *BIC:* in a direct mechanism, truthful reporting is optimal for each type given beliefs and truthful reports by the others. *DSIC:* truthful reporting is optimal against every report by the others. DSIC implies BIC; the converse need not hold.
- **G4.** In pure exchange, with no transaction costs or information problems, all mutually beneficial trades occur. With production, a firm with market power knows extra output lowers the price on its existing sales, so it produces where $P > MC$. Units that consumers value above cost are not produced (Notes 4.7).

