# ECON 5560 Seminar Reflections (Fall 2026)

Drafts for Canvas "Seminar Reflections" (due Sat Dec 19, 11:59 PM). One submission per seminar. Papers are on the Desktop.

## Reflection 1: Tim Richards, 11/06/2026

On November 6, Tim Richards from Arizona State presented "GLP-1s, Product Design and Pricing," joint work with Justin Bina. The question was how food manufacturers respond when more shoppers go on GLP-1 drugs and start wanting more protein, studied with NielsenIQ scanner data on frozen entrees in five U.S. markets from 2022 to 2024.

What stuck with me is that the paper treats protein content as a strategic choice, the same way it treats price. Firms don't just reprice. They reformulate. In their simulations, repricing alone cuts consumer surplus by about two thirds, but once firms also reformulate toward more protein, consumer surplus roughly doubles even though prices end up about a third higher. I would have guessed higher prices meant consumers lose. The result only flips because the model lets the product itself change.

The demand side connected directly to our replication. Richards estimates a BLP random-coefficients model, which is basically a market-level version of the mixed logit we've been using for Eppink et al., where people value attributes differently. He also finds that cross-price elasticities line up with protein content, so products compete on their attributes, not the category they're filed under. That's the same intuition behind our Project 2 argument that GICS codes miss who actually competes with whom. My question is how sensitive the welfare result is to the assumed 9.25% jump in how much GLP-1 users value protein, since that number seems to be doing a lot of the work.

## Reflection 2: Ying Chen, 11/20/2026

On November 20, Ying Chen from Johns Hopkins presented "How to Sequence Questions," a theory paper with Jan Zápal. The setting is a job interview, a witness examination, or an audit: one side holds private, verifiable information, and the other side decides which topics are open for discussion and in what order.

The part I found most interesting was the cherry-picking equilibrium. When asked a question, the agent always reveals the best signal they're allowed to, so each answer tells the principal the maximum of the signals asked about and pushes down beliefs about the rest. That makes the order of questions a real design choice. Whether the principal should ask a string of narrow questions or start broad and narrow down depends on the shape of the signal distribution (a log-submodular versus log-supermodular reverse hazard rate), which I'll admit I had to look up afterwards.

It reminded me of Quasar, an investment model I built as an undergrad. The backtest looked great until one of our economics members asked a single, narrow question about how the rolling window was built, and that question exposed leakage a broad "does this work?" never would have. It also ties to my LLM labor-market signals replication, since both are about what an employer can actually learn when the candidate controls what gets shown. The question I left with: as firms hand first-round interviews to AI screeners, could one be built to follow the optimal sequence, and would candidates learn to game it?

## Reflection 3: Albert Saiz, 12/04/2026

On December 4, Albert Saiz from MIT presented "Building More Than Homes: How Interior Housing Upgrades Catalyze Welfare and Investment." The paper evaluates Hogares Saludables, a program run by Colombia's largest cement company that renovates kitchens, floors, and bathrooms for low-income households in three cities, paired with a 40-hour construction and life-skills course.

The result I found most interesting was the crowd-in. A simple model says that if someone fixes your house for free, you should spend less on it yourself. Instead, 31% of treated households went on to make more improvements afterward. They also find better mental health, fewer fevers in young children, lower unemployment, and less debt, with no effect on domestic violence.

What I kept thinking about was identification. Neighborhoods were randomized, but local organizations chose which households got in (partly because the team couldn't safely enter gang-controlled areas without them), which left baseline imbalances. So the main estimates use difference-in-differences with propensity score matching rather than a clean comparison of means. Clustering at the census section, the actual randomization unit, leaves only mental health and debt significant at 5%. That felt familiar from our Eppink replication, where the conditional logit only reproduced once we grouped by design card. In both cases, how you group observations decides how confident you can be in the headline result. I'd want to know which outcomes they'd stand behind if they could only report the randomization-unit estimates.
