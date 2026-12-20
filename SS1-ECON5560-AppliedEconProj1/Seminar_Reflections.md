# ECON 5560 Seminar Reflections (Fall 2026)

Drafts for Canvas "Seminar Reflections" (due Sat Dec 19, 11:59 PM). One submission per seminar. Papers are on the Desktop.

## Reflection 1: Tim Richards, 11/06/2026

Tim Richards from Arizona State came in on 11/06 and talked about "GLP-1s, Product Design and Pricing" (with Justin Bina). Basically: a lot of people are on Ozempic-type drugs now, they want more protein, so what do food companies do about it? He looked at frozen entrees using grocery scanner data from 2022 to 2024.

The part I liked is that companies don't just change prices, they change the actual food. If you only let them reprice, consumers get hit pretty hard (surplus drops by about two thirds). But once they can also reformulate toward more protein, consumers end up roughly twice as well off, even though prices go up about a third. I honestly would've guessed higher prices = consumers lose, so that flip surprised me.

The demand model is a BLP random-coefficients setup, which is pretty much a bigger version of the mixed logit we've been fighting with in our Eppink replication, so it was cool to see it used on real market data. He also found that products compete based on their protein content, not just because they're all "frozen entrees," which is kind of the same idea as our Project 2 pitch that GICS doesn't really capture who competes with who. My question: a lot rides on their assumption that GLP-1 users value protein 9.25% more. How much does the big welfare number move if that's off?

## Reflection 2: Ying Chen, 11/20/2026

On 11/20 Ying Chen from Johns Hopkins presented "How to Sequence Questions" (with Jan Zápal). It's a theory paper about situations like job interviews or audits, where one person has the info and the other person gets to pick what to ask about and in what order.

The idea that stuck with me is "cherry-picking." If you ask someone a question, they'll just show you the best thing they've got that fits it. So every answer tells you something, but only the flattering part, and the order you ask in actually matters a lot. Sometimes you want a bunch of narrow questions, sometimes you want to start broad and zoom in, and it depends on the shape of the distribution of signals (there was a log-supermodular condition in there that I had to look up after, not gonna lie).

This hit close to home. When I was working on Quasar, my investment algorithm in undergrad, the backtest looked amazing until someone asked one really specific question about how the rolling window was built, and that's what exposed the data leakage. A broad "does this work?" would never have caught it. It also lines up with my LLM labor-market signals replication, since both are about what employers can really learn when candidates control what they show. What I'm left wondering: now that companies are using AI for first-round interviews, could you train one to ask questions in the optimal order, and how fast would people figure out how to game it?

## Reflection 3: Albert Saiz, 12/04/2026

Albert Saiz from MIT presented on 12/04: "Building More Than Homes: How Interior Housing Upgrades Catalyze Welfare and Investment." It's about a program in Colombia, run by a cement company, that redoes kitchens, floors, and bathrooms for low-income families and throws in a 40-hour construction and life-skills class.

The coolest result to me was that people kept investing after. You'd think if someone fixes your house for free, you'd spend less on it yourself. Nope. About 31% of the families went on to do more improvements on their own. They also found better mental health, fewer fevers in little kids, lower unemployment, and less debt, but no change in domestic violence.

What I kept thinking about was how they got their estimates. They randomized neighborhoods, but local groups picked which families got in (partly because the team literally couldn't walk into gang-controlled areas without them), so the groups weren't balanced at the start. They fixed that with diff-in-diff plus propensity score matching. But when you cluster at the neighborhood level, which is how it was actually randomized, only mental health and debt stay significant at 5%. That felt really familiar from our Eppink replication, where the results only matched once we grouped by design card. Kind of wild how much a grouping choice can change what you're allowed to claim. I'd want to ask which results they'd still stand behind using only the neighborhood-level numbers.
