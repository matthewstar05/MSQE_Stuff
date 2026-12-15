# ECON 5030 Walkthrough Key

This key goes with the [predicted practice final](Predicted_Final_Questions.pdf). The question shapes come from the December 10 review notes, the 2026 midterm and answer key, and PS3-PS4. Each question is reproduced word for word from the practice paper. Read the walkthrough for the reasoning, then use **What to write** as the compact exam response. It includes the equations or justification needed to answer the prompt.

| Question | What to practice writing first |
| --- | --- |
| [1. Bayesian game](#1-bayesian-game) | A complete strategy for each type, then a matrix with expected payoffs |
| [2. First-degree price discrimination](#2-first-degree-price-discrimination) | Each type's efficient quantity, then the fee that leaves zero net surplus |
| [3. Cournot, collusion, and grim trigger](#3-cournot-collusion-and-grim-trigger) | One firm's profit, then a separate stream for keeping the quota or cheating |
| [4. Perfect competition, efficiency, and equity](#4-perfect-competition-efficiency-and-equity) | Industry marginal cost and the feasible surplus benchmark |
| [5. The revelation principle](#5-the-revelation-principle) | A type-to-message mapping from the original equilibrium |

## 1. Bayesian game

**Suggested sources.** The 2026 midterm uses an extensive form and contingent strategies in its sequential game, then asks for the normal form and all mixed equilibria in its simultaneous game. Problem Set 4 questions 2.11-2.14 and the December 10 review notes ask for a Bayesian game in normal form with marked best responses and equilibria. This version uses new payoffs and starts with a specific prior.

> **Question setup**

Player 1 and Player 2 choose simultaneously. Player 1 chooses $h_1$ or $t_1$. Player 2 has a privately observed type $\theta_2\in\{1,2\}$ and chooses $h_2$ or $t_2$. Nature selects type 1 with probability $\mu=3/4$ and type 2 with probability $1/4$. Player 1 knows these probabilities but does not observe Player 2's type. Payoffs are listed as $(u_1,u_2)$.

Player 1 receives 5 when the action labels match and 2 when they differ. Type 1 of Player 2 receives 3 when the actions differ and 0 when they match. Type 2 receives 3 when they match and 0 when they differ.

### (a) Describe the game and information

**As asked.** Specify the Bayesian game, including each player's information and the prior. Draw its game tree and mark the information sets. In one or two sentences, explain why Player 2 must specify a complete plan.

**Walkthrough.**

There are two players and the action sets are $A_1=\{h_1,t_1\}$ and $A_2=\{h_2,t_2\}$. Player 1 has one type. Player 2's type set is $\Theta_2=\{1,2\}$. Nature draws type 1 with probability $3/4$ and type 2 with probability $1/4$. Player 2 sees the draw. Player 1 sees neither the draw nor Player 2's action before choosing.

To draw the extensive form, put Nature at the root and make two branches with probabilities $3/4$ and $1/4$. Below each branch, draw Player 1's decision node and join the two Player 1 nodes in one information set because Player 1 cannot distinguish the types. From each Player 1 action, draw a Player 2 node for the type chosen by Nature. For each type, join its nodes after $h_1$ and $t_1$ in one information set because Player 2 does not observe Player 1's simultaneous move. Only Player 2 observes the type. Neither player observes the other's action before choosing.

Player 2 must specify an action for each possible type, including a type that might not be realized. A pure strategy is a complete contingent plan.

![The game tree. A dashed line connects nodes that one player cannot tell apart. Player 1 has one information set, and Player 2 has one per type.](../Figures/Predicted_Final_Bayesian_Tree.png){width=94%}

> **What to write**

$N=\{1,2\}$, $A_i=\{h_i,t_i\}$, $\Theta_1$ is a singleton, and $\Theta_2=\{1,2\}$ with prior $(3/4,1/4)$. Only Player 2 observes $\theta_2$. Start the tree with Nature. Join the two Player 1 nodes and, for each type separately, join the two Player 2 nodes after $h_1$ and $t_1$. Label the terminals with the payoffs in the diagram. Player 2’s pure strategy specifies one action for each of its possible types.

### (b) Pure strategies and normal form

**As asked.** List both players' pure strategies. Construct the ex ante normal form. Show how to calculate at least one cell of expected payoffs.

**Walkthrough.**

Player 1 has $S_1=\{h_1,t_1\}$. Player 2 has two actions for each of two types, so Player 2 has $S_2=\{HH,HT,TH,TT\}$. The first letter is type 1's action, and the second is type 2's action. For example, $HT$ means play $h_2$ when type 1 and $t_2$ when type 2.

Normal-form payoffs are **ex ante**. Multiply each type-contingent payoff by that type's probability, then add. For example, against $HT$, if Player 1 chooses $h_1$, Player 1 earns 5 when Player 2 is type 1 because the labels match and 2 when Player 2 is type 2 because they differ. The expected payoff is $(3/4)5+(1/4)2=17/4$. Player 2 gets 0 from either type in that cell. The entire matrix is

| Player 1 | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | $(5,3/4)$ | $(17/4,0)$ | $(11/4,3)$ | $(2,9/4)$ |
| $t_1$ | $(2,9/4)$ | $(11/4,3)$ | $(17/4,0)$ | $(5,3/4)$ |

For instance, in the $h_1,TH$ cell, type 1 plays $t_2$, so the actions differ, producing the payoff pair $(2,3)$. Type 2 plays $h_2$, which matches Player 1. The expected payoffs are $(3/4)2+(1/4)5=11/4$ for Player 1 and $(3/4)3+(1/4)3=3$ for Player 2.

> **What to write**

$S_1=\{h_1,t_1\}$ and $S_2=\{HH,HT,TH,TT\}$, with letters in type order. For example, $(h_1,HT)$ gives $\tfrac34(5,0)+\tfrac14(2,0)=(17/4,0)$. The ex ante matrix is below, with best responses marked for part (c).

### (c) Mark best responses and check pure equilibria

**As asked.** Mark all best responses in the ex ante payoff matrix, using separate marks for Player 1 and Player 2. Is there a pure Nash equilibrium?

**Walkthrough.**

Mark Player 1's highest first payoff in each column and Player 2's highest second payoff in each row. When there is a tie, mark each best response.

| Player 1 | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | (**5**, $3/4$) | (**17/4**, 0) | ($11/4$, **3**) | (2, $9/4$) |
| $t_1$ | (2, $9/4$) | ($11/4$, **3**) | (**17/4**, 0) | (**5**, $3/4$) |

Player 1's best responses are $h_1$ to $HH$ and $HT$, and $t_1$ to $TH$ and $TT$. Player 2's best response is $TH$ to $h_1$, and $HT$ to $t_1$. Neither of Player 2's best responses is met by Player 1's best response in that column. Therefore, the ex ante game has no pure Nash equilibrium.

> **What to write**

A dot marks a Player 1 best response and a star marks a Player 2 best response. No cell has both marks, so there is **no pure NE**.

| | $HH$ | $HT$ | $TH$ | $TT$ |
| --- | --- | --- | --- | --- |
| $h_1$ | $(5^{\bullet},3/4)$ | $((17/4)^{\bullet},0)$ | $(11/4,3^\star)$ | $(2,9/4)$ |
| $t_1$ | $(2,9/4)$ | $(11/4,3^\star)$ | $((17/4)^{\bullet},0)$ | $(5^{\bullet},3/4)$ |

### (d) Find and check mixed equilibria

**As asked.** Find all mixed strategy equilibria at this prior. Let $x=\Pr(h_1)$, $y=\Pr(h_2\mid\theta_2=1)$, and $z=\Pr(h_2\mid\theta_2=2)$. State a concrete equilibrium as probabilities over complete plans, then verify that each player and each positive probability type is choosing a best response.

**Walkthrough.**

Use interim incentives for each type of Player 2. The type is known to that player when choosing an action.

**Step 1. Find type 1's best response.** Let $x=\Pr(h_1)$. Type 1 gets 3 from $h_2$ when Player 1 chose $t_1$, and 3 from $t_2$ when Player 1 chose $h_1$. Thus

$$
u_2(h_2\mid\theta_2=1)=3(1-x),\qquad
u_2(t_2\mid\theta_2=1)=3x.
$$

Type 1 chooses $h_2$ if $x<1/2$, chooses $t_2$ if $x>1/2$, and can use either action or mix at $x=1/2$.

**Step 2. Find type 2's best response.** Type 2 earns 3 from matching, so

$$
u_2(h_2\mid\theta_2=2)=3x,\qquad
u_2(t_2\mid\theta_2=2)=3(1-x).
$$

Type 2 chooses $t_2$ if $x<1/2$, chooses $h_2$ if $x>1/2$, and can use either action or mix at $x=1/2$. Together, when $x<1/2$ Player 2 plays $HT$. When $x>1/2$ Player 2 plays $TH$. At $x=1/2$ each type is indifferent.

**Step 3. Find Player 1's best response.** Let $y=\Pr(h_2\mid\theta_2=1)$ and $z=\Pr(h_2\mid\theta_2=2)$. The overall probability of meeting $h_2$ is $r=(3/4)y+(1/4)z$. Player 1's expected payoffs are

$$
u_1(h_1)=5r+2(1-r)=2+3r,\qquad
u_1(t_1)=2r+5(1-r)=5-3r.
$$

Player 1 chooses $h_1$ if $r>1/2$, chooses $t_1$ if $r<1/2$, and can mix only if $r=1/2$.

**Step 4. Combine the best responses.** If $x<1/2$, Player 2 plays $HT$, so $y=1,z=0$ and $r=3/4$. Player 1 would then choose $h_1$, which contradicts $x<1/2$. If $x>1/2$, Player 2 plays $TH$, so $y=0,z=1$ and $r=1/4$. Player 1 would choose $t_1$, contradicting $x>1/2$. Thus every equilibrium has $x=1/2$.

At $x=1/2$, both types of Player 2 are indifferent. Player 1 is willing to mix only when $r=1/2$. Therefore all equilibrium behavior is described by

$$
x=\frac12,\qquad
\frac34y+\frac14z=\frac12,
\qquad 0\le y,z\le1.
$$

An easy concrete equilibrium uses $y=z=1/2$. In the normal form, Player 2 can implement those type-specific probabilities by mixing equally between complete plans $HH$ and $TT$. Let Player 1 also mix equally between $h_1$ and $t_1$. Each type of Player 2 is indifferent because Player 1 mixes evenly. Player 1 faces $h_2$ with probability $r=1/2$, so Player 1's expected payoff from either action is $7/2$. Each type of Player 2 earns $3/2$ from either action. No player or positive-probability type can gain by changing their choice.

The continuum of equilibria comes from the same equation. For example, $y=1/3,z=1$ also gives $r=1/2$. Then Player 2 can play $HH$ with probability $1/3$ and $TH$ with probability $2/3$. Both plans prescribe $h_2$ for type 2. Only $HH$ prescribes $h_2$ for type 1. If you want the entire family written as normal-form mixtures, let $p_{HH},p_{HT},p_{TH},p_{TT}$ be nonnegative weights that sum to 1. Substitute $y=p_{HH}+p_{HT}$ and $z=p_{HH}+p_{TH}$ into the equilibrium condition above. Every set of weights that satisfies it is a best response when $x=1/2$.

> **What to write**

All BNE have $x=1/2$ and $3y/4+z/4=1/2$, with $y,z\in[0,1]$. If $x<1/2$ then Player 2 uses $HT$, so $h_1$ is optimal for Player 1. If $x>1/2$ then Player 2 uses $TH$, so $t_1$ is optimal. Both contradict the proposed $x$. At $x=1/2$ both types of Player 2 are indifferent. Player 1 is indifferent exactly when $\Pr(h_2)=3y/4+z/4=1/2$. For example, Player 1 can mix half-and-half over $h_1,t_1$ and Player 2 half-and-half over $HH,TT$. Either action pays $7/2$ to Player 1 and $3/2$ to either type of Player 2. For complete-plan weights $(p_{HH},p_{HT},p_{TH},p_{TT})$, use $y=p_{HH}+p_{HT}$ and $z=p_{HH}+p_{TH}$.

### (e) How the answer changes for a smaller prior

**As asked.** Briefly explain how the equilibrium condition changes if $0<\mu<1/2$.

**Walkthrough.**

If $0<\mu<1/2$, the same type best responses imply two pure Bayesian equilibria, $(t_1,HT)$ and $(h_1,TH)$, in addition to mixed equilibria with $x=1/2$ and $\mu y+(1-\mu)z=1/2$. At $x<1/2$, Player 2 plays $HT$, so Player 1 faces $h_2$ with probability $\mu<1/2$ and prefers $t_1$. At $x>1/2$, plan $TH$ gives Player 1 $h_2$ with probability $1-\mu>1/2$, so Player 1 prefers $h_1$. This gives the two pure equilibria. The larger type-1 prior $\mu=3/4$ reverses those inequalities, eliminating both pure equilibria and leaving only the mixed family described above.

> **What to write**

For $0<\mu<1/2$, the pure BNE are $(t_1,HT)$ and $(h_1,TH)$. Player 1 faces $h_2$ with probability $\mu<1/2$ against $HT$ and $1-\mu>1/2$ against $TH$. The mixed BNE still satisfy $x=1/2$ and $\mu y+(1-\mu)z=1/2$.

## 2. First-degree price discrimination

**Sources.** ECON 5030 Problem Set 4, Price Discrimination, parts 1.a and 1.c, and its Learning Guide. The problem above changes the demand intercepts and customer counts. The setup follows the course's inverse-demand, marginal-cost, and two-part-tariff framework.

> **Question setup**

A monopolist sells a divisible good to two observable customer types. There are 25 customers of type $L$ and 15 customers of type $H$. Each customer of type $L$ has inverse demand $P_L(x)=12-x$, and each customer of type $H$ has inverse demand $P_H(x)=16-x$, where $x$ is the amount purchased by one customer. The monopolist's constant marginal cost is $MC=4$. A two-part tariff is written $(A,p,\bar q)$, where $A$ is a fixed entry fee, $p$ is the price per unit, and $\bar q$ is a quantity cap.

### (a) Find the efficient quantity and total surplus for each type

**As asked.** For each type, find the efficient quantity and maximum total surplus created by serving one customer. Explain the condition used to find the efficient quantity.

**Walkthrough.**

Efficient output makes the value of the last unit equal its marginal cost. In symbols, set the customer's inverse demand equal to $MC=4$.

For type $L$, $12-x_L=4$, so $x_L^*=8$. For type $H$, $16-x_H=4$, so $x_H^*=12$. The high-value customer purchases more because that customer's willingness to pay is greater at every quantity.

Total surplus is willingness to pay minus production cost. If inverse demand is $a-x$, willingness to pay for $x$ units is the area under inverse demand:

$$
V(x)=\int_0^x(a-q)\,dq=ax-\frac{x^2}{2}.
$$

Subtracting production cost $4x$ gives $W(x)=(a-4)x-x^2/2$. Equivalently, at the efficient quantity, the total surplus is the triangle between demand and the constant marginal-cost line. Therefore

$$
W_L(8)=\frac12(12-4)(8)=32,\qquad
W_H(12)=\frac12(16-4)(12)=72.
$$

These are the full gains available from serving one customer of each type. The triangle formula and the integral give the same answer.

> **What to write**

Efficiency sets marginal willingness to pay equal to $MC=4$, giving $x_L^*=12-4=8$ and $x_H^*=16-4=12$. The gains per customer are the triangles $\tfrac12(12-4)8=32$ and $\tfrac12(16-4)12=72$.

### (b) Set the type-specific two-part tariffs

**As asked.** The seller observes each customer's type and may offer different tariffs. Find a tariff for each type that implements its efficient quantity and extracts all available surplus. Show how to choose the per-unit price, the cap, and the fee.

**Walkthrough.**

For first-degree price discrimination, the seller can see each customer's type and tailor that customer's contract. Choose the per-unit price $p=MC=4$. Then the customer chooses the efficient quantity where willingness to pay for the last unit equals 4. A cap equal to the efficient quantity works. Since type is observable and $p=4$, the buyer also chooses the efficient quantity with a higher cap or no cap. If type is hidden, a cap changes what a high type can get from a low-type plan, as shown in (d).

The fee can equal the customer's consumer surplus before the fee. It extracts all the gains from trade and leaves the customer exactly indifferent between buying and declining.

| Type | Efficient quantity and cap | Unit price | Fixed fee |
| --- | ---: | ---: | ---: |
| $L$ | $\bar q_L=8$ | $p_L=4$ | $A_L=W_L(8)=32$ |
| $H$ | $\bar q_H=12$ | $p_H=4$ | $A_H=W_H(12)=72$ |

Thus the two tariffs are $(32,4,8)$ for type $L$ and $(72,4,12)$ for type $H$. Under either tariff, the intended buyer's net utility is zero, so participation requires a tie-breaking assumption. Assume customers accept a tariff when their utility is zero. If they instead decline at a tie, reduce each fee by a small amount. This sacrifices an arbitrarily small amount of profit and keeps the efficient quantities.

The ability to choose the fee based on type is essential. This is a type-specific offer that exploits information the seller has. When the seller cannot observe type, it cannot require a customer to choose a particular labeled contract. The customer selects whichever offer gives greater utility, or declines.

> **What to write**

Set $p=4$ to implement the efficient quantities, cap at those quantities, and charge the resulting surplus as the fee. The tariffs $(A,p,\bar q)$ are $(32,4,8)$ for $L$ and $(72,4,12)$ for $H$. Both types have zero net utility and accept at equality under the stated tie rule.

### (c) Calculate profit, surplus, and deadweight loss

**As asked.** Assume buyers accept when they are indifferent between buying and declining. Calculate the monopolist's total profit, consumers' total surplus, total surplus, and deadweight loss under these tariffs. Explain why the quantities are efficient.

**Walkthrough.**

With $p=MC$, the seller earns no margin per unit. Each customer's profit is therefore the entry fee.

$$
\Pi=25A_L+15A_H=25(32)+15(72)=800+1080=1880.
$$

Customers' net surplus after fees is zero under the tie convention, so aggregate consumer surplus is $CS=0$. Total surplus counts customer value and production cost together before dividing the gains between the buyer and seller. Each low-type customer creates 32 and each high-type customer creates 72:

$$
TS=25(32)+15(72)=1880.
$$

The seller receives all of this total surplus as profit, while customer surplus is zero. Thus

$$
DWL=TS_{\mathrm{efficient}}-TS_{\mathrm{actual}}=1880-1880=0.
$$

There is no deadweight loss because each type buys through the efficient quantity where its marginal willingness to pay equals marginal cost.

> **What to write**

Unit sales have zero margin. Total profit is $25(32)+15(72)=1880$, $CS=0$, and $TS=1880$. Each type buys until its marginal value equals marginal cost, so $DWL=0$.

### (d) Check whether the same tariffs separate hidden types

**As asked.** Now suppose type is hidden and the seller offers the same two tariffs from part (b) as a menu. A customer can decline either offer and receives utility zero. At $p=4$, the utility before the entry fee for a type with inverse demand $a-x$ who purchases $x$ units is $U(x)=\int_0^x(a-q)\,dq-4x$. The intended outcome is that type $L$ selects its low cap and type $H$ selects its high cap. Calculate the utility each type gets from its intended tariff and the other type's tariff. Does this menu separate customers? State any tie assumption needed.

**Walkthrough.**

When type is hidden, the seller cannot assign a tariff based on a customer's label. The two offers become a menu. To check whether a menu separates types, calculate every type's payoff from every offer, then compare it with the outside option of utility zero.

At $p=4$, the net utility before a fee is $U(x)= (a-4)x-x^2/2$. A customer buying below the efficient quantity has the following utilities:

- A low type buying the low-plan cap of 8 receives $U_L(8)=8(8)-8^2/2=64-32=32$. Subtracting the low fee gives $32-32=0$.
- A low type taking the high plan faces a cap of 12 but only wants 8 units at price 4, since $12-8=4$. The low type's utility is $U_L(8)-72=32-72=-40$. The low type can do better by choosing the low plan or declining.
- A high type taking the low plan buys the capped 8 units. Its net utility before the fee is $U_H(8)=12(8)-8^2/2=96-32=64$. After the low fee, the high type receives $64-32=32$.
- A high type buying under the high plan takes 12 units and receives $U_H(12)-72=72-72=0$.

| Customer type | Low plan $(32,4,8)$ | High plan $(72,4,12)$ | Decline |
| --- | ---: | ---: | ---: |
| $L$ | $0$ | $-40$ | $0$ |
| $H$ | $32$ | $0$ | $0$ |

The low type is willing to take the low plan at a tie with declining. The high type strictly prefers the low plan, which gives utility 32 compared with zero from the high plan. Both types choose the low plan under the tie convention, so the menu pools them.

This check explains why first-degree discrimination needs observable types. The seller's ability to set the right fee for each type does not by itself make those separate fees incentive compatible when buyers choose their own plans. A hidden-type seller must adjust the menu, often leaving utility to the high type or reducing the low-type quantity. The course's Problem Set 4 second-degree menu illustrates those adjustments.

> **What to write**

With a common per-unit price of 4, the $L$ type buys 8 units under either plan. The $H$ type buys 8 under the low plan and 12 under the high plan. Net utilities are:

| | Low plan | High plan | Decline |
| --- | ---: | ---: | ---: |
| $L$ | 0 | $-40$ | 0 |
| $H$ | 32 | 0 | 0 |

$H$ strictly prefers the low plan. If $L$ accepts at zero, both choose the low plan. The menu fails to separate types.

## 3. Cournot, collusion, and grim trigger

**Modeled on** 2026 Midterm 3.1-3.3, PS3 §1, PS4 §2 (1.a), and Course Notes §6.3-6.4. This version keeps the midterm's rising marginal cost and applies PS4's repeated-game logic to it.

> **Question setup**

Two identical firms choose quantities $q_1,q_2\ge0$ simultaneously. Market inverse demand is $P(Q)=30-Q$, where $Q=q_1+q_2$. Each firm has cost $C_i(q_i)=q_i^2$.

### (a) Derive the best response before using symmetry

**As asked.** Write the one-period game in normal form. Derive each firm's best response, including the zero-output case. Sketch both best responses in the $(q_1,q_2)$ plane.

**Walkthrough.**

There are two players, the firms. Each strategy set is $[0,\infty)$ because a firm can choose any nonnegative quantity. The payoff is profit. Firm $i$ sells $q_i$ units at the price determined by both firms' outputs. If $j$ denotes its rival, the payoff is

$$
\pi_i(q_i,q_j)=(30-q_i-q_j)q_i-q_i^2
              =(30-q_j)q_i-2q_i^2.
$$

Hold the rival's quantity $q_j$ fixed while differentiating. The derivative is $30-q_j-4q_i$. The second derivative is $-4$, so the profit function is concave. The best response is

$$
BR_i(q_j)=\max\left\{0,\frac{30-q_j}{4}\right\}.
$$

For example, a rival quantity of 10 gives $BR_i(10)=5$. Once the rival supplies at least 30, the best response is zero. With $q_1$ horizontal and $q_2$ vertical, firm 2's sloped segment joins $(0,7.5)$ to $(30,0)$. Firm 1's segment joins $(7.5,0)$ to $(0,30)$. Each extends along its zero-output axis beyond 30 units of rival output.

> **What to write**

The two firms each have strategy set $[0,\infty)$ and profit $\pi_i=(30-q_i-q_j)q_i-q_i^2$. Since $\partial\pi_i/\partial q_i=30-q_j-4q_i$ and $\partial^2\pi_i/\partial q_i^2=-4$, $BR_i(q_j)=\max\{0,(30-q_j)/4\}$. On $(q_1,q_2)$ axes, connect $(0,30)$ to $(7.5,0)$ for Firm 1 and $(0,7.5)$ to $(30,0)$ for Firm 2. Extend each along its own zero-output axis and mark $(6,6)$.

### (b) Find the one-period Nash equilibrium

**As asked.** Find the Cournot Nash quantities, market price, and profit per firm.

**Walkthrough.**

With both firms producing, solve $4q_1+q_2=30$ and $q_1+4q_2=30$. Subtract the two equations to get $3(q_1-q_2)=0$. The firms therefore produce equal quantities. Writing $q^N$ for each firm's quantity gives $5q^N=30$.

| What to report | Calculation |
| --- | --- |
| Quantity per firm | $q^N=6$ |
| Total quantity and price | $Q^N=12$, $P^N=30-12=18$ |
| Profit per firm | $\pi_N=18(6)-6^2=72$ |

At $(6,6)$ each firm is best responding. A corner with one firm producing zero would have the other firm produce $7.5$. The best response to $7.5$ is positive, so the zero-output firm would want to change its choice. The same check rules out both firms producing zero.

> **What to write**

Each firm solves $q^N=(30-q^N)/4$, giving $q_1=q_2=6$. Thus $Q^N=12$, $P^N=18$, and $\pi_N=18(6)-6^2=72$ per firm.

### (c) Calculate cooperation, deviation, and punishment profits

**As asked.** The same game now repeats forever. Quantities are publicly observed after each period. Both firms use the same discount factor $\delta\in(0,1)$. Find the total output that maximizes joint profit and split it equally. Find the profit per firm on that path. Find the best one-period deviation and the resulting profit when exactly one firm cheats.

**Walkthrough.**

**Cooperation.** To find the cartel target, maximize the firms' combined profit. For a fixed total $Q$, sharing the output equally minimizes the production cost because $q_1^2+q_2^2$ is smallest at $q_1=q_2=Q/2$. Joint profit is then

$$
(30-Q)Q-2(Q/2)^2=30Q-\tfrac32Q^2.
$$

Set the derivative $30-3Q$ equal to zero. This gives cartel output $Q^M=10$, price $P^M=20$, and a quota of $q_C=5$ for each firm. Each earns $\pi_C=20(5)-5^2=75$.

**Deviation.** To find the best one-period deviation, hold the rival at its cartel quota of 5. The firms move simultaneously, so the rival sees the cheating only after making its own choice. The best deviation is $q_D=BR_i(5)=25/4$. At that output the market price is $30-5-25/4=75/4$. The deviator earns

$$
\pi_D=\frac{75}{4}\frac{25}{4}-\left(\frac{25}{4}\right)^2
      =\frac{625}{8}=78.125.
$$

**Punishment.** From part (b), the one-shot Cournot equilibrium pays $\pi_N=72$ per firm. These are three **per-firm, one-period** profits: $75$, $78.125$, and $72$.

> **What to write**

An equal split minimizes cost at any $Q$. Joint profit is $30Q-\tfrac32Q^2$, so $Q^M=10$, $P^M=20$, and each firm sells 5 and earns $\pi_C=75$. Against the rival’s quota of 5, $q_D=BR_i(5)=25/4$ and $\pi_D=625/8$.

### (d) Write the strategy and compare the two paths

**As asked.** Write a grim-trigger strategy as a rule for both kinds of history: no past deviation and at least one past deviation. Use permanent reversion to one-shot Cournot Nash play. Starting in the period when a firm considers cheating, show both payoff paths and calculate the minimum $\delta$ for which the cartel is a subgame-perfect Nash equilibrium. Explain why the punishment is credible.

**Walkthrough.**

Grim trigger tells each firm what to do after any history. Produce 5 today if both firms have always produced 5. After any firm has deviated in a prior period, produce 6 today and in every later period. A firm that deviates during punishment leaves the punishment in place.

| If you are considering cheating today | Today ($t=0$) | Next period ($t=1$) | Period $t\ge2$ |
| --- | ---: | ---: | ---: |
| Keep cooperating | $75$ | $75$ | $75$ each period |
| Cheat once, then follow grim trigger | $625/8$ | $72$ | $72$ each period |

> Today earns the unweighted payoff. The punishment begins next period, so its first payoff has weight $\delta$. Grim trigger makes the switch permanent.

**Compare present values.** A constant stream of $x$ starting today is $x(1+\delta+\delta^2+\cdots)=x/(1-\delta)$. The same stream beginning next period has value $\delta x/(1-\delta)$. Cooperation is a best response if

$$
\begin{aligned}
\frac{75}{1-\delta}
  &\ge \frac{625}{8}+\frac{72\delta}{1-\delta}\\[2pt]
600 &\ge 625-49\delta\\
\delta &\ge \frac{25}{49}\approx0.5102.
\end{aligned}
$$

Read the same inequality as an immediate gain of $625/8-75=25/8$ versus a discounted future loss of $3\delta/(1-\delta)$. Each future punishment period costs $75-72=3$ in foregone profit.

**If the exam changes the numbers.** Write $\pi_C$ for the profit from keeping the quota, $\pi_D$ for the best one-period deviation profit, and $\pi_N$ for the punishment profit per period. When $\pi_D>\pi_C>\pi_N$, the same algebra gives $\delta_{\min}=(\pi_D-\pi_C)/(\pi_D-\pi_N)$.

**Check the punishment itself.** In a punishment period the rival produces 6. Your best response is $BR_i(6)=6$, and deviating cannot undo or alter the punishment. Thus the strategy passes the one-shot deviation check after punishment histories for every $\delta$. It passes after cooperation histories when $\delta\ge25/49$. Both checks together establish subgame perfection. At equality a firm is indifferent on the cooperation path.

> **What to write**

Play 5 if both firms have always played 5. After any previous deviation, play 6 forever. The two payoff paths are $(75,75,75,\ldots)$ and $(625/8,72,72,\ldots)$. The cooperation constraint is $75/(1-\delta)\ge625/8+72\delta/(1-\delta)$, or $\delta\ge25/49$. After a prior deviation, 6 is a best response to 6, and a further deviation leaves all future play unchanged. Thus grim trigger is subgame perfect exactly when $\delta\ge25/49$.

### (e) Test the discount factor

**As asked.** At $\delta=1/2$, compare the two present values and decide whether a firm cheats while its rival follows the proposed strategy.

**Walkthrough.**

At $\delta=1/2$, keeping the agreement is worth $75/(1-1/2)=150$. Cheating is worth $625/8+(1/2)72/(1-1/2)=150.125$. The firm cheats because it gains $0.125$. As a check, $1/2<25/49$.

> **What to write**

At $\delta=1/2$, $V_C=150$ and $V_D=150.125$. A one-period deviation is profitable by $0.125$, so the cartel cannot be sustained by the proposed strategy.

## 4. Perfect competition, efficiency, and equity

**Modeled on** 2026 Midterm 3.4-3.6 and its answer key (surplus, competition, and the fixed-quantity variation), PS3 §1, and Course Notes §5.2.2. The transfer uses the quasilinear preferences supplied in this problem.

> **Question setup**

Use the same demand and cost functions as in Question 3. Take as given that the one-period Cournot outcome is $Q^C=12$ and $P^C=18$. For the surplus and transfer questions, use one representative buyer with quasilinear preferences and two identical producer-owners. Quasilinear here means a dollar transferred changes that person's welfare by one dollar without changing their willingness to pay for the good.

### (a) Find the competitive benchmark

**As asked.** Treat the firms as price takers and derive industry supply from each firm's cost. Solve for the competitive price and quantity. Sketch demand and industry marginal cost. Label the two market outcomes and shade the deadweight-loss region under Cournot.

**Walkthrough.**

A price-taking firm treats $p$ as given and maximizes $pq_i-q_i^2$. Its first-order condition is $p-2q_i=0$. At a nonnegative price it supplies $q_i=p/2$. **Add the firms' quantities at the same price** to get industry supply $Q=p/2+p/2=p$. On a graph with $Q$ on the horizontal axis, the inverse supply line is $p=Q$. It is also the industry marginal cost: both firms together can make $Q$ at minimum cost $2(Q/2)^2=Q^2/2$, which has derivative $Q$.

Set inverse demand equal to that line:

$$
30-Q^*=Q^*\quad\Longrightarrow\quad Q^*=15,\qquad p^*=15.
$$

At $Q=12$, the buyer values an additional unit at 18 and its marginal production cost is 12. The missing units from 12 to 15 are where demand lies above marginal cost. The lost-surplus triangle has base 3 and height 6, so $DWL=\tfrac12(3)(6)=9$.

![Demand, industry marginal cost, and the shaded deadweight loss between Cournot output of 12 and competitive output of 15.](../Figures/Predicted_Final_Welfare.png){width=86%}

> **What to write**

Each price-taking firm sets $p=2q_i$, so industry supply is $Q=p/2+p/2=p$. $30-Q^*=Q^*$ implies $(Q^*,P^*)=(15,15)$. Plot $P=30-Q$ and $MC=Q$, mark Cournot at $(12,18)$ and competition at $(15,15)$, and shade the triangle between the curves on $[12,15]$. Its area is $\tfrac12(3)(6)=9$.

### (b) Separate the size of surplus from who receives it

**As asked.** Calculate consumer surplus, producer surplus, and total surplus under both market structures. Who gains and who loses when the market moves to competition? Is the move itself a Pareto improvement? If costless lump-sum transfers are available, exhibit a transfer that makes all three people strictly better off.

**Walkthrough.**

Consumer surplus is the triangle between demand and the price. Producer surplus is revenue minus variable costs. Here there are zero fixed costs, so industry producer surplus equals the two firms' profits added together.

| Outcome | Consumer surplus | Producer surplus | Total surplus |
| --- | ---: | ---: | ---: |
| Cournot | $\frac12(30-18)12=72$ | $18(12)-12^2/2=144$ | $216$ |
| Competition | $\frac12(30-15)15=112.5$ | $15(15)-15^2/2=112.5$ | $225$ |
| Change | $+40.5$ | $-31.5$ | $+9$ |

The buyer gains 40.5 and the producer-owners lose 31.5 in total. The move by itself is **not a Pareto improvement** because the firms' owners are worse off. With costless lump-sum transfers, have the buyer pay 36 in total and give 18 to each owner. The buyer keeps $40.5-36=4.5$ in additional surplus. Each owner gains $18-31.5/2=2.25$. Thus everybody gains with that transfer. A transfer strictly between 31.5 and 40.5, split equally between the two owners, does the same.

> **What to write**

Cournot has $(CS,PS,TS)=(72,144,216)$. Competition has $(112.5,112.5,225)$. The buyer gains 40.5 while the two owners lose 31.5 total, so the move alone is not a Pareto improvement. If the buyer gives 18 to each owner in a lump sum, the buyer still gains 4.5 and each owner gains 2.25.

### (c) State the theorem and explain its scope

**As asked.** State the first welfare theorem and explain the logic behind it. What can you conclude about Pareto efficiency at a competitive equilibrium? Can you conclude the distribution is equitable? Explain using your results.

**Walkthrough.**

A **competitive equilibrium** has consumers choosing their preferred affordable bundles, firms maximizing profit at given prices, and markets clearing. In the course's model with continuous, locally nonsatiated preferences, every competitive equilibrium allocation is **Pareto efficient**. There is no feasible reallocation that makes someone strictly better off while keeping everyone else at least as well off.

**Why.** At the equilibrium prices a strictly preferred bundle must cost more than that household's budget, or it could have chosen the bundle. A weakly preferred bundle must cost at least the budget. If it cost less, local nonsatiation would give the household a nearby, strictly preferred bundle that it could still afford. Adding those costs up makes any proposed Pareto improvement cost more than aggregate income. Feasibility and profit maximization give the opposite bound: the feasible resources and production are worth at most aggregate income at those prices. Both bounds cannot hold.

**What to say about equity.** Equity is a judgment about how the gains are distributed. The theorem gives an efficiency result for competitive allocations. It does not pick a fairness criterion or say who should receive the gains. In this example the efficient market creates nine additional units of total surplus, yet the owners' producer surplus falls. The transfer illustrates how the same efficient quantity can support different distributions.

> **What to write**

With continuous, locally nonsatiated preferences in the course’s competitive model, every competitive equilibrium is Pareto efficient. At equilibrium prices, a proposed Pareto improvement costs strictly more than aggregate income by household optimality and local nonsatiation. Feasibility and firms’ profit maximization bound its value by aggregate income, a contradiction. Equity needs a separate criterion. Here competition raises total surplus while lowering producer surplus.

### (d) Change the feasible set for the endowment case

**As asked.** Suppose instead that each seller already holds six units, further production is impossible, and each unit has a reservation value of 12 to its seller. All 12 units sell at 18. Is there a deadweight loss relative to the best feasible allocation of this endowment? Explain what changes about the benchmark.

**Walkthrough.**

Only 12 units exist, and each seller values a unit at 12. The buyer values even unit 12 at $30-12=18$, so trading every available unit creates gains. All 12 trade, with **zero deadweight loss relative to what is feasible**. Units 13 through 15 were feasible to produce in the earlier model. They are unavailable in the fixed-endowment model. On a graph, available supply ends at 12, so the old triangle to the right of 12 no longer measures an attainable gain.

> **What to write**

The endowment makes only 12 units available. The buyer values the last at 18, above the owners’ reservation value of 12. All mutually beneficial units already trade, so $DWL=0$ in that feasible set. The earlier calculation counted units 13 through 15 because they could be produced.

## 5. The revelation principle

**Course references.** ECON 5030 Course Notes, Sections 8.2-8.5, especially Theorem 8.4 (Bayesian revelation principle), Theorem 8.5 (dominant-strategy version), and Section 8.3.1 (participation). The example below uses new numbers to practice the construction.

> **Question setup**

One buyer privately values a single unit at $v_L=2$ or $v_H=6$, with common prior probabilities $1/3$ and $2/3$, respectively. Receiving the good and paying $t$ gives the buyer utility $v-t$. Declining gives zero.

The seller offers two messages. **Pine** gives no unit and charges zero. **Oak** gives one unit for a payment of 4.

### (a) Identify the type, messages, and rule

**As asked.** Identify the type, the available messages, and the outcome rule.

**Walkthrough.**

The buyer's **type** is its private value, $v\in\{2,6\}$. Value changes the buyer's utility from receiving the good, so it is payoff-relevant private information. Before anyone learns the buyer's type, the prior assigns probability $1/3$ to the low value and $2/3$ to the high value.

The buyer's available **messages** in the original mechanism are Pine and Oak. A message is what the buyer can choose to communicate. The **outcome rule** translates a chosen message into an allocation and a transfer:

- Pine gives no unit and charges $0$.
- Oak gives one unit and charges $4$.

A mechanism includes both the message choices and the rule that produces the outcome. Knowing that two types are possible does not mean the seller observes which type arrived.

> **What to write**

The private type is $v\in\{2,6\}$. The message set is $\{\text{Pine},\text{Oak}\}$. If $q$ denotes allocation and $t$ payment, then $g(\text{Pine})=(0,0)$ and $g(\text{Oak})=(1,4)$.

### (b) Find the equilibrium of the indirect mechanism

**As asked.** Compare Pine, Oak, and declining for each type. Find a pure-strategy Bayesian Nash equilibrium and state who receives the good and what they pay.

**Walkthrough.**

The buyer chooses its message after observing its own value. Compute utility for each possible type and message. Also include the outside option of declining, which yields zero.

| Buyer's type | Pine | Oak | Decline |
| --- | ---: | ---: | ---: |
| $v_L=2$ | $0$ | $2-4=-2$ | $0$ |
| $v_H=6$ | $0$ | $6-4=2$ | $0$ |

A low-value buyer gets zero from Pine and also zero from declining. It never benefits from Oak. A high-value buyer gets utility $2$ from Oak, compared with zero from Pine or declining.

Thus one pure-strategy Bayesian Nash equilibrium is

$$
s^*(v_L)=\text{Pine},\qquad s^*(v_H)=\text{Oak}.
$$

A Bayesian Nash equilibrium means that each type is choosing an optimal message given its beliefs and the other players' strategies. There is only one privately informed participant here, so there are no other players' types or strategies to average over. At this equilibrium, a low type sends Pine and a high type sends Oak. The seller therefore implements no sale at the low type and a sale for $4 at the high type.

The low type is indifferent between Pine and declining. Because the problem permits weak best responses, choosing Pine is an equilibrium. Declining gives the same allocation and payment as Pine, so either equilibrium choice implements the same outcome.

> **What to write**

In the order (Pine, Oak, decline), the low type’s utilities are $(0,-2,0)$ and the high type’s are $(0,2,0)$. One pure BNE has the low type send Pine and receive no unit at zero payment, and the high type send Oak and buy at 4. The low type is indifferent to declining.

### (c) Construct and check the direct mechanism

**As asked.** Construct a direct mechanism that reproduces those equilibrium outcomes. Compare truth and a false report for each type.

**Walkthrough.**

A **direct mechanism** asks each buyer type to report its type directly. The report set is $\{v_L,v_H\}$. The revelation-principle construction translates each report into the message that type would have sent in the original equilibrium, then applies the original rule.

$$
g_D(\hat v)=g\bigl(s^*(\hat v)\bigr),
$$

where $\hat v$ is the reported value, $s^*$ is the original equilibrium messaging rule, and $g$ is the original outcome rule. Here the translation is:

| Report | Original message used by the construction | Direct outcome |
| --- | --- | --- |
| $v_L=2$ | Pine | No unit, payment $0$ |
| $v_H=6$ | Oak | One unit, payment $4$ |

Now explicitly check every type's reports.

| True type | Report $v_L=2$ | Report $v_H=6$ | Best report |
| --- | ---: | ---: | --- |
| $v_L=2$ | $0$ | $2-4=-2$ | Truthful, $v_L$ |
| $v_H=6$ | $0$ | $6-4=2$ | Truthful, $v_H$ |

For the low type, reporting high would reproduce the Oak message and give utility $-2$. For the high type, reporting low would reproduce Pine and give utility $0$ rather than $2$. Neither type benefits from a false report. Truthful reports therefore reproduce the equilibrium outcome of the original mechanism.

The message names themselves did not tell us who the buyer was. Pine corresponded to the low type and Oak corresponded to the high type only because that was the equilibrium mapping in this particular mechanism.

> **What to write**

Let $s^*(2)=\text{Pine}$ and $s^*(6)=\text{Oak}$. Set $g_D(\hat v)=g(s^*(\hat v))$, giving $(q,t)=(0,0)$ for report 2 and $(1,4)$ for report 6. The low type gets $0$ from truth and $-2$ from lying. The high type gets $2$ from truth and $0$ from lying.

### (d) Connect the example to the revelation principle

**As asked.** State the Bayesian revelation principle. Is truth-telling Bayesian incentive compatible? Is it dominant-strategy incentive compatible? Explain how having a single buyer affects the comparison.

**Walkthrough.**

The **Bayesian revelation principle** says that if an outcome rule is achieved in a pure-strategy Bayesian Nash equilibrium of some mechanism, a direct BIC mechanism can reproduce that outcome under truthful reports for every type profile with positive prior probability. For the construction, use

$$
g_D(\hat v)=g\bigl(s^*(\hat v)\bigr).
$$

If a buyer reports a different type, the direct mechanism sends the message that the reported type would have used in the original equilibrium. A profitable false report in the direct mechanism would therefore have been a profitable message deviation in the original mechanism. Since the original messages were equilibrium choices, this deviation cannot improve the buyer's payoff.

With several players the same construction takes a whole profile of type reports $\hat\theta$. It feeds each report $\hat\theta_i$ through that player's original equilibrium strategy $\sigma_i^*$ and runs $g$ on the resulting messages.

In this example, truthful reporting is **Bayesian incentive compatible (BIC)** because each type maximizes its expected utility by reporting truthfully, given its beliefs and truthful reports by others. There are no other buyers whose reports create uncertainty, so expected utility here is just the utility in the table.

Truthful reporting is also **dominant-strategy incentive compatible (DSIC)** in this example. DSIC asks whether truth is optimal against every report of the other participants, for every relevant type. Since there are no other participants making private reports, there is no opposing report to condition on. The inequalities we checked are the same for BIC and DSIC in this single-buyer case.

With multiple participants, BIC and DSIC are different requirements. BIC checks truth against truthful reports by others in conditional expectation, averaging over uncertainty in their types. DSIC checks truth against every possible report by others. DSIC implies BIC when everyone else reports truthfully. BIC alone does not generally imply DSIC.

The principle simplifies the search for outcomes by letting us study direct, truthful-report mechanisms. It does not say every desired outcome is achievable, or that truth is the only equilibrium.

> **What to write**

If an outcome rule is implemented in a pure BNE, a direct BIC mechanism can implement the same outcome on the prior’s support under truthful reports. A false report reproduces a deviation in the original mechanism, so it cannot improve expected utility. Truth is BIC here and also DSIC because there are no other strategic reports to consider. In general, BIC checks expected utility given truthful reports by others. DSIC checks optimality against every other report profile.

### (e) Check participation separately

**As asked.** Check individual rationality and explain how it differs from incentive compatibility.

**Walkthrough.**

**Individual rationality (IR)** asks whether each type is willing to participate instead of taking its outside option. The outside option here gives utility zero.

- Low type: truthful participation gives $0$, equal to its outside option.
- High type: truthful participation gives $2$, more than its outside option of $0$.

The mechanism is individually rational for both types, using a weak inequality. The low type is just willing to participate.

Incentive compatibility asks which message or report a participant prefers **after entering**. Individual rationality asks whether the participant prefers **entering at all**. A mechanism could make truth the best report among the offered choices and still give the buyer less utility than declining. Check both conditions.

> **What to write**

Truthful participation gives utilities $0$ and $2$, both at least the outside option of zero, so IR holds for both types. IC compares truth with another report. IR compares participation with declining.

### Course materials used

- [December 10 review notes](../Review_Session/econ5030_final_review_session_2026-12-10.pdf), [2026 midterm](../Midterm/Midterm%205030%202026.pdf), and [midterm answer key](../Midterm/Answer_Key.pdf). The review notes specify the topics. The midterm shows the expected sequence of definitions, calculations, and interpretation.
- [Problem Set 3](../Problem_Sets/ProblemSet3/Problem%20Set%203%20Econ%205030_26.pdf) and [Problem Set 4](../Problem_Sets/ProblemSet4/Problem%20Set%204_26.pdf), with the [PS4 Learning Guide](../Problem_Sets/ProblemSet4/PS4_LearningGuide.pdf). Use PS3 for quantity-based competition and PS4 for tariffs, repeated Cournot, and Bayesian games.
- [Course Notes, Chapters 1-8](../Course_Notes/Course_Notes_5030_Chapters_1-8.pdf) and the [final study guide](../Study_Guide.pdf). The [earlier practice set](Practice_Problems.md) includes extra pre-midterm questions on preferences and timing.
