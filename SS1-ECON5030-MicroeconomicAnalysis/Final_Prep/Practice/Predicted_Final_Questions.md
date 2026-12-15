# ECON 5030 Predicted Final

> **Unofficial practice final.** These original questions follow the topics your professor flagged in the December 10 review and the style of the 2026 midterm and problem sets. The exact questions, numbers, and grouping are practice predictions.

Show your reasoning. For equilibrium questions, write each strategy set before you mark or solve the matrix. For welfare questions, state the feasible benchmark before computing a loss. Use the [walkthrough key](Predicted_Final_Walkthrough.pdf) after attempting the problems.

## 1. Bayesian game

Player 1 and Player 2 choose simultaneously. Player 1 chooses $h_1$ or $t_1$. Player 2 has a privately observed type $\theta_2\in\{1,2\}$ and chooses $h_2$ or $t_2$. Nature selects type 1 with probability $\mu=3/4$ and type 2 with probability $1/4$. Player 1 knows these probabilities but does not observe Player 2's type. Payoffs are listed as $(u_1,u_2)$.

Player 1 receives 5 when the action labels match and 2 when they differ. Type 1 of Player 2 receives 3 when the actions differ and 0 when they match. Type 2 receives 3 when they match and 0 when they differ.

**(a)** Specify the Bayesian game, including each player's information and the prior. Draw its game tree and mark the information sets. In one or two sentences, explain why Player 2 must specify a complete plan.

**(b)** List both players' pure strategies. Construct the ex ante normal form. Show how to calculate at least one cell of expected payoffs.

**(c)** Mark all best responses in the ex ante payoff matrix, using separate marks for Player 1 and Player 2. Is there a pure Nash equilibrium?

**(d)** Find all mixed strategy equilibria at this prior. Let $x=\Pr(h_1)$, $y=\Pr(h_2\mid\theta_2=1)$, and $z=\Pr(h_2\mid\theta_2=2)$. State a concrete equilibrium as probabilities over complete plans, then verify that each player and each positive probability type is choosing a best response.

**(e)** Briefly explain how the equilibrium condition changes if $0<\mu<1/2$.

## 2. First-degree price discrimination

A monopolist sells a divisible good to two observable customer types. There are 25 customers of type $L$ and 15 customers of type $H$. Each customer of type $L$ has inverse demand $P_L(x)=12-x$, and each customer of type $H$ has inverse demand $P_H(x)=16-x$, where $x$ is the amount purchased by one customer. The monopolist's constant marginal cost is $MC=4$. A two-part tariff is written $(A,p,\bar q)$, where $A$ is a fixed entry fee, $p$ is the price per unit, and $\bar q$ is a quantity cap.

**(a)** For each type, find the efficient quantity and maximum total surplus created by serving one customer. Explain the condition used to find the efficient quantity.

**(b)** The seller observes each customer's type and may offer different tariffs. Find a tariff for each type that implements its efficient quantity and extracts all available surplus. Show how to choose the per-unit price, the cap, and the fee.

**(c)** Assume buyers accept when they are indifferent between buying and declining. Calculate the monopolist's total profit, consumers' total surplus, total surplus, and deadweight loss under these tariffs. Explain why the quantities are efficient.

**(d)** Now suppose type is hidden and the seller offers the same two tariffs from part (b) as a menu. A customer can decline either offer and receives utility zero. At $p=4$, the utility before the entry fee for a type with inverse demand $a-x$ who purchases $x$ units is $U(x)=\int_0^x(a-q)\,dq-4x$. The intended outcome is that type $L$ selects its low cap and type $H$ selects its high cap. Calculate the utility each type gets from its intended tariff and the other type's tariff. Does this menu separate customers? State any tie assumption needed.

## 3. Cournot, collusion, and grim trigger

Two identical firms choose quantities $q_1,q_2\ge0$ simultaneously. Market inverse demand is $P(Q)=30-Q$, where $Q=q_1+q_2$. Each firm has cost $C_i(q_i)=q_i^2$.

**(a)** Write the one-period game in normal form. Derive each firm's best response, including the zero-output case. Sketch both best responses in the $(q_1,q_2)$ plane.

**(b)** Find the Cournot Nash quantities, market price, and profit per firm.

**(c)** The same game now repeats forever. Quantities are publicly observed after each period. Both firms use the same discount factor $\delta\in(0,1)$. Find the total output that maximizes joint profit and split it equally. Find the profit per firm on that path. Find the best one-period deviation and the resulting profit when exactly one firm cheats.

**(d)** Write a grim-trigger strategy as a rule for both kinds of history: no past deviation and at least one past deviation. Use permanent reversion to one-shot Cournot Nash play. Starting in the period when a firm considers cheating, show both payoff paths and calculate the minimum $\delta$ for which the cartel is a subgame-perfect Nash equilibrium. Explain why the punishment is credible.

**(e)** At $\delta=1/2$, compare the two present values and decide whether a firm cheats while its rival follows the proposed strategy.

## 4. Perfect competition, efficiency, and equity

Use the same demand and cost functions as in Question 3. Take as given that the one-period Cournot outcome is $Q^C=12$ and $P^C=18$. For the surplus and transfer questions, use one representative buyer with quasilinear preferences and two identical producer-owners. Quasilinear here means a dollar transferred changes that person's welfare by one dollar without changing their willingness to pay for the good.

**(a)** Treat the firms as price takers and derive industry supply from each firm's cost. Solve for the competitive price and quantity. Sketch demand and industry marginal cost. Label the two market outcomes and shade the deadweight-loss region under Cournot.

**(b)** Calculate consumer surplus, producer surplus, and total surplus under both market structures. Who gains and who loses when the market moves to competition? Is the move itself a Pareto improvement? If costless lump-sum transfers are available, exhibit a transfer that makes all three people strictly better off.

**(c)** State the first welfare theorem and explain the logic behind it. What can you conclude about Pareto efficiency at a competitive equilibrium? Can you conclude the distribution is equitable? Explain using your results.

**(d)** Suppose instead that each seller already holds six units, further production is impossible, and each unit has a reservation value of 12 to its seller. All 12 units sell at 18. Is there a deadweight loss relative to the best feasible allocation of this endowment? Explain what changes about the benchmark.

## 5. The revelation principle

One buyer privately values a single unit at $v_L=2$ or $v_H=6$, with common prior probabilities $1/3$ and $2/3$, respectively. Receiving the good and paying $t$ gives the buyer utility $v-t$. Declining gives zero.

The seller offers two messages. **Pine** gives no unit and charges zero. **Oak** gives one unit for a payment of 4.

**(a)** Identify the type, the available messages, and the outcome rule.

**(b)** Compare Pine, Oak, and declining for each type. Find a pure-strategy Bayesian Nash equilibrium and state who receives the good and what they pay.

**(c)** Construct a direct mechanism that reproduces those equilibrium outcomes. Compare truth and a false report for each type.

**(d)** State the Bayesian revelation principle. Is truth-telling Bayesian incentive compatible? Is it dominant-strategy incentive compatible? Explain how having a single buyer affects the comparison.

**(e)** Check individual rationality and explain how it differs from incentive compatibility.
