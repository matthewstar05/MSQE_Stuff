# Project 2 Proposal: Percentage-Weighted and Text-Based Alternatives to GICS

**Team:** Sydney, Matthew, Daniel (Finance Option)  

With GICS classifications and the 2024 MSCI GICS methodology available online, we can benchmark directly against GICS instead of relying only on proxies. Building on **Chan, Lakonishok, and Swaminathan (2007)**, which compares within-industry vs. outside-industry return comovement, we propose two alternative classification systems for our client's long-horizon strategy targeting industries with structurally inelastic supply and rising demand.

## Why GICS Falls Short

GICS assigns each company one bucket once a business line passes 60% of revenue and updates slowly via annual reviews. As MSCI's own manual notes, Amazon sits 100% in Broadline Retail (Consumer Discretionary), ignoring AWS and advertising. Chan et al. (2007) also show GICS performs unevenly: Energy large-caps reach 0.44 excess return correlation at 8-digit GICS while Consumer Discretionary drops to 0.17, and pure return clustering loses 41% of its spread out-of-sample (0.22 down to 0.13).

## Two Alternative Classification Proposals

1. **Percentage-Weighted Multi-Industry Splits:** Rather than one binary label, each firm gets percentage weights summing to 100% across industries. Our pilot builds out-of-fold weights from 10-K Item 1 text, and our full model will anchor them with SEC segment revenues and CapEx. In our pilot, Amazon splits **67% Tech / 33% Consumer Discretionary**, Tesla splits **53% Tech / 47% Consumer Discretionary**, and First Solar splits **65% Tech / 26% Consumer Discretionary / 9% Energy**.
2. **Dynamic 10-K Text Networks with Supply-Inelasticity Tags:** Using cosine similarity across 10-K filings (Hoberg–Phillips style, updated immediately on new filings), each firm gets a dynamic peer network plus supply-bottleneck indicators (CapEx-to-depreciation, PP&E intensity, and 10-K capacity language) to separate valuation peers from supply-chain peers.

## Numerical Horse Race: Text-Based vs. GICS

Vamvourellis et al. (2023) showed 10-K LLM embeddings explained **12.3% more** monthly return variance than GICS Industry (11.9% vs. 10.6%) and boosted peer correlations by **15%** (0.471 vs. 0.409).

In our own pilot across **140 S&P 500 firms** in Energy (21), Consumer Discretionary (46), and Information Technology (73) using 2021–2026 returns and SEC 10-Ks:
- **Information Technology:** Top-5 10-K peers hit 0.318 5-year excess return correlation—**38% higher** than 6-digit GICS (0.230) and **12.5% higher** than 8-digit GICS (0.282).
- **Consumer Discretionary:** Density-matched 10-K networks beat 6-digit GICS by **14.3%** (0.309 vs. 0.270), though GICS-8 led in Energy (0.697 vs. 0.590).
- **Percentage-Weighted Attribution:** On 1-year monthly returns, out-of-fold percentage weights beat binary 6-digit GICS in Adjusted R-squared (**32.0% vs. 30.0%**, **6.7% higher** with fewer parameters) and beat 2-digit GICS by **8.9%** (14.7% vs. 13.5%).

## Multi-Facet Development and Testing Plan

Next, we will scale to the **S&P 1500 / Russell 3000** and benchmark both proposals against GICS (2/4/6/8-digit), SIC, Fama–French 48, and statistical clusters across five facets: (1) **multi-horizon out-of-sample return comovement** (1M–5Y, large- vs. small-cap), (2) **return attribution and portfolio tracking error**, (3) **sales growth and valuation multiple dispersion** (EV/EBITDA, P/E), (4) **lead-time on earnings surprises and GICS reclassifications**, and (5) **supply-inelasticity risk separation**.

*Team Charter & Attribution: Code and drafts live in GitHub (`SS1-ECON5560-AppliedEconProj1/Project2_Industry_Classification/`) with weekly syncs and human verification of AI-assisted work. Matthew ran the pilot and drafted this proposal; Sydney sourced Chan et al. (2007); final team roles will be confirmed at kickoff.*
