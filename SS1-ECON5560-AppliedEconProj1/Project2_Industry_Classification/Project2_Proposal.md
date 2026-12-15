# ECON S5560 — Project 2 Proposal: Alternative & Percentage-Weighted Industry Classifications Beyond GICS

**Project:** Finance Option #7 — *A Better Industry Classification Than GICS*  
**Team:** Sydney, Matthew, Daniel  
**Date:** December 14, 2026  
**Submission Components:** Proposal write-up (this document) + active GitHub repository (`SS1-ECON5560-AppliedEconProj1/Project2_Industry_Classification/`, pilot code in `pilot/pilot_horse_race.py`)  

---

## Executive Summary & Research Question

Institutional equity investors rely on the **Global Industry Classification Standard (GICS)** to form peer groups for relative valuation, portfolio risk control, and thematic exposure. Yet GICS assigns every public company **one discrete label** from a fixed four-tier hierarchy. The peers used for valuation multiples are therefore forced to match the peers used for supply-chain exposure, and multi-segment companies are collapsed into whichever business line clears a 60% revenue cutoff. For our client—who runs longer-term strategies going long in industries with **structurally inelastic supply and rising demand** and wants to spot supply/demand shifts **months earlier**—single-bucket classification hides cross-sector exposures and masks real risk overlap.

**Research Question:** *Within one to three sectors, can text-based and percentage-weighted industry classifications outperform incumbent GICS codes on return comovement, cross-sectional return attribution, and multi-facet economic homogeneity chosen in advance?*

**Benchmark Access Update:** Official GICS methodology rules and company-level GICS classifications **are publicly accessible online** (e.g., S&P 500/400/600 constituent mappings paired with the [MSCI August 2024 GICS Methodology](https://www.msci.com/indexes/documents/methodology/0_MSCI_Global_Industry_Classification_Standard_GICS_Methodology_20240801.pdf)). This allows us to benchmark directly against **GICS at all four levels (2-, 4-, 6-, and 8-digit)** alongside SEC EDGAR **SIC** codes. Grounded in **Chan, Lakonishok, & Swaminathan (2007)** (*Financial Analysts Journal*, 63(6): 56–70), this proposal:
1. Documents GICS mechanics and the empirical baseline from Chan et al. (2007), Hoberg & Phillips (2016, 2020, 2025), and Vamvourellis et al. (2023);
2. Proposes **three alternative classification systems**, including **percentage-weighted multi-industry exposure vectors**;
3. Presents an **original numerical "horse race"** across **140 S&P 500 firms** in Energy (10), Consumer Discretionary (25), and Information Technology (45) using live SEC 10-K Item 1 filings and 5 years of stock returns; and
4. Outlines a **five-facet Spring development and evaluation benchmark** against GICS, SIC, Fama–French, and statistical clusters.

---

## 1. Benchmark Mechanics & Literature Foundation

### 1.1 How GICS Is Calculated and Updated (MSCI GICS Methodology, Aug 2024)

Per MSCI and S&P Dow Jones Indices (*GICS Methodology*, Sections 1.1–1.3, 3–6), GICS assigns every equity to a strictly mutually exclusive four-tier taxonomy: **11 Sectors (2-digit)**, **25 Industry Groups (4-digit)**, **74 Industries (6-digit)**, and **163 Sub-Industries (8-digit)**.

- **Assignment rule (Sections 3.1 & 3.3):** Using annual reports as the primary source (supplemented by earnings and market perception), a company is assigned to the single Sub-Industry capturing **more than 60% of revenues**. If no single activity exceeds 60%, MSCI/S&P selects the Sub-Industry providing a majority of *both* revenues and earnings, or uses conglomerate buckets (*Industrial Conglomerates*, *Multi-Sector Holdings*).
- **Built-in distortion for multi-segment firms (Section 3.1 example):** MSCI's own manual cites **Amazon.com (FY2022)**: 43% Online Stores + 4% Physical Stores + 23% Third-Party Seller Services = 70% Broadline Retail, placing Amazon 100% into Sub-Industry `25503030` (*Broadline Retail*, Sector `25` Consumer Discretionary) and giving **0% weight** to **Amazon Web Services (16% of sales, and a much larger share of operating profits)**, **Advertising (7%)**, and **Subscription Services (7%)**.
- **Update method & frequency (Sections 4–6):** Individual company assignments are reviewed **annually** upon new annual reports (or upon major corporate restructurings/client requests), explicitly minimizing changes by disregarding temporary fluctuations. Broad taxonomy revisions occur only via confidential **Annual GICS Structure Reviews** and client consultations led by the joint MSCI/S&P DJI Operations Committee.

### 1.2 Baseline Empirical Framework: Chan, Lakonishok, & Swaminathan (2007)

Chan, Lakonishok, & Swaminathan (2007, *FAJ* 63(6): 56–70) judge classification schemes by comparing average pairwise time-series correlations of monthly returns inside vs. outside each assigned industry over non-overlapping 5-year blocks (1975–2004 CRSP universe, minimum 3 firms per industry):

- `ρ̄_within,i = mean(ρ_ij for j in I, j != i)` and `ρ̄_outside,i = mean(ρ_ij for j not in I)`
- Discrimination spread: `Δρ̄ = ρ̄_within − ρ̄_outside` (evaluated on both **raw** returns and **excess** returns net of an equal-weighted market index).

Four findings from Chan et al. (2007) anchor our study design:
1. **GICS beats Fama–French 48 parsimoniously, with diminishing returns past 6 digits (Tables 1 & 3):** For large-cap stocks (NYSE deciles 5–10), simple mean raw within-industry correlations rise from **0.38** (GICS-2) to **0.40** (GICS-4), **0.43** (GICS-6), and **0.44** (GICS-8), with spreads `Δρ̄` of **0.13, 0.14, 0.17, and 0.18** (vs. **0.40** / `Δρ̄ = 0.13–0.14` for 48 Fama–French industries). Removing market effects sharpens the gap: **excess-return correlations** rise from **0.17** (GICS-2) to **0.20** (GICS-4), **0.24** (GICS-6), and **0.25** (GICS-8) vs. **0.18** for FF-48 (extra-market peer variance explained rises from **3.24%** in FF-48 to **5.26%** reported for GICS-6), with gains largely tailing off past 6-digit GICS.
2. **Sector heterogeneity is stark (Tables 1, 3, & 7):** Homogeneous commodity sectors show strong internal alignment—**Energy (10)** reaches **0.55** raw / **0.44** excess return correlation and **0.51** trailing 4-quarter sales-growth (`GS4Q`) correlation at GICS-8—whereas **Consumer Discretionary (25)** averages **0.44** raw but only **0.17** excess return correlation and **0.15** sales-growth correlation at GICS-8 (**0.05** excess at GICS-2).
3. **Small-cap comovement is severely attenuated (Tables 4–5):** Below-median market-cap stocks average just **0.08–0.09** excess correlation across GICS levels (**0.21–0.23** raw), drowned out by idiosyncratic volatility.
4. **Pure return clustering fails out-of-sample (Table 6):** Hierarchical clustering on 5-year past returns (40 clusters) yields `Δρ̄ = +0.22` (`0.51` within vs. `0.29` outside) in-sample, but drops to **+0.13** (`0.39` vs. `0.26`) out-of-sample—no better than 10 broad GICS-2 sectors—and collapses to **+0.02** out-of-sample for small caps. *Therefore, stable classifications must rely on economic and textual business fundamentals, not return clustering alone.*

---

## 2. Proposed Alternative Classification Systems

To fix GICS's winner-take-all single-label rule, annual committee lag, and conflation of valuation vs. supply-chain peers, we propose **three complementary classification systems**:

### Proposal 1 (Percentage-Weighted): Multi-Industry Fractional Exposure Vectors (`w_i in Δ^(M-1)`)

Instead of assigning firm `i` a binary one-hot vector `C_i in {0,1}^M`, we assign a normalized **percentage-weight vector** `w_i = (w_i1, ..., w_iM)` with `w_im >= 0` and `sum_m w_im = 1` across `M` industries:
- **Variant 1A — Text-Inferred Soft Industry Weights (Prototyped Now):** Out-of-fold L2-regularized multinomial logistic models (plus a sparse calibrated variant `w_im ∝ p_im^2.5` keeping entries `>= 8%`, renormalized to 100%) trained on SEC 10-K Item 1 business descriptions, directly generalizing BlackRock's soft-GICS use case (Vamvourellis et al., 2023, Section 5).
- **Variant 1B — Segment-Revenue & CapEx-Anchored Fractional Vectors (Spring Build):** Pure narrative text can over-weight buzzwords (e.g., an oilfield service firm highlighting digital software). In Spring, we will parse **SEC XBRL / ASC 280 segment revenues, operating income, and CapEx** from 10-K footnotes and blend audited financial shares with 10-K semantic weights so companies like Amazon and Tesla reflect actual revenue/profit splits.
- **Generalized Comovement & Return Attribution:** Pairwise industry overlap `O_ij = (w_i · w_j) / (||w_i|| ||w_j||) in [0, 1]` reduces identically to `0/1` GICS membership when `w_i` is one-hot, giving overlap-weighted correlations:
  - `ρ̄_within,i^(w) = sum_{j != i} O_ij ρ_ij / sum_{j != i} O_ij`, `ρ̄_outside,i^(w) = sum_{j != i} (1 - O_ij) ρ_ij / sum_{j != i} (1 - O_ij)`
  - And continuous cross-sectional return attribution `R_{i,t} = α_t + sum_m β_{m,t} w_{im} + ε_{i,t}`.

### Proposal 2: Event-Driven Text-Based Network Classifications (Dynamic 10-K/10-Q Embeddings & TNIC)

Building on **Hoberg & Phillips (2016, 2025)** and **Vamvourellis et al. (2023)**, we replace rigid, committee-reviewed boxes with firm-specific, non-transitive competitor networks based on pairwise cosine similarity `s_ij` over:
- **Lexical TF-IDF vectors** on 10-K Item 1 (unigrams + bigrams, calibrated to match GICS-6/GICS-8 pair density via threshold `τ`, or continuous similarity kernels), and
- **Dense Transformer Embeddings** (pre-trained/domain-adapted SBERT / FinBERT / Doc2Vec on Item 1 + Item 7 MD&A).
Unlike GICS's annual review, peer sets update automatically upon every **10-K or 10-Q filing**, surfacing strategic pivots months earlier.

### Proposal 3: Dual-Axis Value-Chain & Supply-Inelasticity Overlay (Client Strategy Mandate)

Directly addressing the client's focus on **structurally inelastic supply + rising demand** and **separating valuation peers from supply-chain peers**, we combine 10-K Item 1/1A supply-chain text and **Vertical TNIC (VTNIC)** / **BEA Input-Output tables** (Fresard, Hoberg, & Phillips, 2020) with physical supply-rigidity metrics (CapEx/Depreciation, PP&E intensity, inventory lead-time and capacity-constraint mentions). Every firm receives both product-market weights (`w_i^prod`, Proposal 1) and upstream/supply-bottleneck scores (`s_i^supply`).

---

## 3. Text-Based vs. GICS Numerical Comparison ("The Horse Race")

### 3.1 Published Literature Benchmarks

| Study | Universe & Method | Verified Numerical Results (GICS vs. Text-Based / Academic) |
| :--- | :--- | :--- |
| **Chan, Lakonishok, & Swaminathan (2007)** | US CRSP large caps, 1975–2004 (6 × 5Y blocks) | **Raw corr.:** GICS-2 `0.38`, GICS-4 `0.40`, GICS-6 `0.43`, GICS-8 `0.44` vs. FF-48 `0.40`. **Excess corr.:** GICS-2 `0.17`, GICS-4 `0.20`, GICS-6 `0.24` (`5.26%` variance), GICS-8 `0.25` vs. FF-48 `0.18` (`3.24%` variance). **Sales growth:** GICS-4 `0.22` within vs. `0.10` outside. |
| **Hoberg & Phillips (2016, 2020, 2025)** | US public firms, 10-K Item 1 TNIC-3 (1996–2023) | Calibrated to 3-digit SIC pair density (~`2.05%` of pairs) and updated annually, TNIC captures cross-boundary rivals missed by fixed codes and outperforms SIC/NAICS/FIC in explaining profitability, sales growth, Tobin's Q, and market risk. |
| **Vamvourellis et al. (2023, BlackRock)** | 2,590 Russell 3000 firms (2022 10-Ks; 2019–2023 returns) | **Daily return corr.:** GICS Sector `0.362`, GICS Industry `0.409` vs. **`0.443`** (`SBERT-PT`, `k=5`) and **`0.471`** (`SBERT-PT`/`PaLM-gecko`, `k=1`). **Monthly attribution `R²`:** GICS Sector `5.2%`, GICS Industry `10.6%` vs. `SBERT-PT` `11.4%`, `GPT-ada` `11.7%`, **`PaLM-gecko` `11.9%`** (**+12.3% relative lift** over GICS Industry). Soft Amazon weights: `35.7%` Cons. Disc., `20.7%` IT, `19.3%` Industrials. |

### 3.2 Original Empirical Pilot Horse Race (140 S&P 500 Firms, Dec 2021–Dec 2026)

We implemented a reproducible empirical pilot (`pilot/pilot_horse_race.py`) spanning **3 S&P 500 sectors**: **Energy (`10`, n=21)**, **Consumer Discretionary (`25`, n=46)**, and **Information Technology (`45`, n=73)**. Of 145 firms, **140 firms** satisfy both complete 60-month (`2022-01`–`2026-12`) and 1,253-day (`2021-12-16`–`2026-12-14`) Yahoo Finance return histories plus extracted SEC EDGAR 10-K Item 1 texts (median **6,084 words**; 3 recent spin-offs `Q, SNDK, SN` lack 5Y returns and `INTC, MCD` use integrated 10-K layouts). Official GICS-2/4/6/8 codes come from MSCI's 2024 hierarchy; SIC codes come from EDGAR; excess returns subtract `SPY`. `Soft-GICS2` and `Soft-GICS6` weights are estimated strictly out-of-fold via 5-fold stratified CV on 10-K TF-IDF vectors (zero leakage).

#### Table 1: Multi-Horizon Pairwise Return Comovement Horse Race (Pilot, N = 140)

| Horizon & Return Type | Model | Firms | Groups | Pair Density | Within (`ρ̄_in`) | Outside (`ρ̄_out`) | Spread (`Δρ̄`) | Paired `t` |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **5Y Monthly — Raw** | GICS-2 (Sector) | 140 | 3 | 0.398 | 0.366 | 0.183 | 0.183 | 13.38 |
| | GICS-4 (Ind. Group) | 140 | 8 | 0.142 | 0.426 | 0.211 | 0.215 | 16.59 |
| | **GICS-6 (Industry)** | 134 | 13 | **0.097** | 0.457 | 0.215 | 0.242 | 18.02 |
| | **Text TNIC (GICS-6 density)** | 133 | — | **0.097** | **0.459** | 0.217 | **0.242** | **18.22** |
| | **GICS-8 (Sub-Industry)** | 121 | 22 | **0.055** | **0.520** | 0.226 | **0.294** | 16.76 |
| | **Text TNIC (GICS-8 density)** | 128 | — | **0.055** | 0.507 | 0.224 | 0.282 | **20.35** |
| | SIC-3 (EDGAR) | 104 | 14 | 0.103 | 0.493 | 0.219 | 0.274 | 14.27 |
| | Text Top-5 Peers | 140 | — | 0.036 | 0.489 | 0.232 | 0.257 | 19.24 |
| | Text Spectral (`K=22`) | 140 | 22 | 0.054 | 0.475 | 0.230 | 0.244 | 15.25 |
| **5Y Monthly — Excess (vs. SPY)** | GICS-6 (Industry) | 134 | 13 | 0.097 | 0.304 | -0.004 | 0.307 | 17.49 |
| | Text TNIC (GICS-6 density) | 133 | — | 0.097 | **0.305** | -0.002 | 0.307 | 17.12 |
| | GICS-8 (Sub-Industry) | 121 | 22 | 0.055 | **0.381** | 0.008 | **0.373** | 16.71 |
| | Text TNIC (GICS-8 density) | 128 | — | 0.055 | 0.371 | 0.006 | 0.365 | **19.79** |
| | Soft-GICS6-Sparse (%-Wtd) | 140 | — | 0.228 | 0.220 | -0.016 | 0.236 | 14.43 |
| **3Y Monthly — Raw** | GICS-6 (Industry) | 134 | 13 | 0.097 | 0.368 | 0.101 | 0.267 | 18.59 |
| | **Text TNIC (GICS-6 density)** | 133 | — | 0.097 | **0.375** | 0.101 | **0.274** | 18.06 |
| | GICS-8 (Sub-Industry) | 121 | 22 | 0.055 | 0.447 | 0.112 | 0.335 | 16.44 |
| | Text TNIC (GICS-8 density) | 128 | — | 0.055 | 0.430 | 0.109 | 0.321 | **20.21** |
| **1Y Daily — Excess (vs. SPY)** | GICS-6 (Industry) | 134 | 13 | 0.097 | **0.364** | -0.007 | **0.371** | 20.34 |
| | Text TNIC (GICS-6 density) | 133 | — | 0.097 | 0.358 | -0.005 | 0.362 | 19.86 |
| | GICS-8 (Sub-Industry) | 121 | 22 | 0.055 | **0.424** | 0.007 | **0.416** | 18.60 |
| | **Text TNIC (GICS-8 density)** | 128 | — | 0.055 | 0.421 | 0.005 | **0.416** | **21.93** |
| | SIC-3 (EDGAR) | 104 | 14 | 0.103 | 0.384 | -0.005 | 0.389 | 15.04 |
| | Text Top-5 Peers | 140 | — | 0.036 | 0.403 | 0.017 | 0.387 | 21.12 |

#### Table 2: Monthly Cross-Sectional Return Attribution (`R²` / `Adj. R²`)

| Classification Model | `df` | 1Y (12m) `R²` / **Adj. `R²`** | 3Y (36m) `R²` / **Adj. `R²`** | 5Y (60m) `R²` / **Adj. `R²`** |
| :--- | :---: | :---: | :---: | :---: |
| GICS-2 (Sector, Binary) | 2 | 14.75% / **13.51%** | 10.57% / **9.26%** | 12.26% / **10.98%** |
| **Soft-GICS2 (%-Weighted, OOF)** | 2 | **15.94% / 14.71%** *(+8.9%)* | **11.11% / 9.81%** *(+5.9%)* | 12.23% / **10.95%** |
| GICS-6 (Industry, >=3, n=134) | 12 | 36.28% / **29.97%** | 28.11% / **20.98%** | 28.09% / **20.96%** |
| **Soft-GICS6 (%-Weighted, OOF, n=140)** | **10** | **36.88% / 31.98%** *(+6.7%)* | 27.50% / **21.88%** *(+4.3%)* | 26.45% / 20.75% |
| SIC-3 (EDGAR, >=3, n=104) | 13 | 38.01% / 29.05% | 29.74% / 19.59% | 32.82% / 23.11% |
| GICS-8 (Sub-Industry, >=3, n=121) | 21 | 47.29% / 36.11% | 38.32% / 25.24% | 38.35% / 25.27% |
| Text Spectral (`K=22`, n=140) | 21 | 42.51% / 32.28% | 34.57% / 22.93% | 34.09% / 22.36% |

#### Table 3: Sector Asymmetry & Multi-Segment Diagnostics (5Y Monthly Excess Correlations)

| Sector (`N`) | GICS-4 | GICS-6 | GICS-8 | Text TNIC (GICS-6 dens.) | Text Top-5 Peers | Empirical Takeaway |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Energy (`10`, n=21)** | 0.588 | 0.623 | **0.697** | 0.538 | 0.590 | Homogeneous commodity firms: GICS-8 leads cleanly. |
| **Consumer Discretionary (`25`, n=46)** | 0.210 | 0.270 | **0.416** | **0.309** *(+14.3% vs. GICS-6)* | 0.277 | Text TNIC outperforms GICS-6 on hybrid platforms. |
| **Information Technology (`45`, n=73)** | 0.196 | 0.230 | 0.282 | **0.235** *(+2.2% vs. GICS-6)* | **0.318** *(+12.5% vs. GICS-8)* | Text Top-5 beats even GICS-8 (+38.1% over GICS-6). |

**Key Numerical Findings from Our Pilot:**
1. **Text networks dominate in overlapping tech/platform sectors and preserve coverage:** In **Information Technology**, 10-K Top-5 peers achieve `0.318` excess correlation vs. `0.282` for GICS-8 (**+12.5%**) and `0.230` for GICS-6 (**+38.1%**). In **Consumer Discretionary**, density-matched Text TNIC beats GICS-6 by **+14.3%** (`0.309` vs. `0.270`). Across all horizons, density-matched Text TNIC matches GICS-8's `0.416` 1Y daily excess spread with higher precision (`t = 21.93` vs. `18.60`) and covers 128 firms instead of dropping singleton sub-industries (`n = 121` for GICS-8, `n = 104` for SIC-3).
2. **Percentage-weighted vectors raise recent return attribution with fewer parameters:** Over the past 1–3 years, `Soft-GICS6` (using **10 df** across all **140 firms**) beats binary `GICS-6` (**12 df**, **134 firms**) in Adjusted `R²`: **31.98% vs. 29.97%** at 1Y (**+6.7% lift**) and **21.88% vs. 20.98%** at 3Y (**+4.3% lift**). `Soft-GICS2` likewise beats binary `GICS-2` by **+8.9%** at 1Y (`14.71%` vs. `13.51%`).
3. **Firm-level weights expose GICS blind spots—and prove why segment revenue anchoring is needed:** Out-of-fold 10-K weights reclassify **Amazon (`AMZN`)** from 100% Broadline Retail (`25`) to **67.2% Info Tech / 32.8% Cons. Disc.** (26.8% IT Services, 23.7% Specialty Retail, 22.1% Software; top peers `ADBE, INTU, MSFT, ORCL`), **Tesla (`TSLA`)** to **53.0% Info Tech / 47.0% Cons. Disc.** (peers `F, GM, FSLR, MU`), and **First Solar (`FSLR`)** (GICS `45` Semiconductors) with **17.8% Oil, Gas & Consumable Fuels** and top peer Baker Hughes (`BKR`, cosine `0.28`). Conversely, pure text drifts when firms emphasize software buzzwords—e.g., **SLB** shifts `59.5%` toward IT—explaining why unanchored `Soft-GICS6-Sparse` trails GICS-6 on overlap-weighted pair correlation (`0.236` vs. `0.307` excess) and directly motivating **Proposal 1B's XBRL segment-revenue anchoring**.

---

## 4. Proposed Development & Multi-Facet Evaluation Benchmark

In the Spring capstone, we will build Proposals 1B, 2, and 3 across the **S&P 1500 / Russell 3000 (2015–2026)**—explicitly covering both large-cap and small-cap regimes—and evaluate them against **GICS (2/4/6/8-digit)**, **SIC-3**, **Fama–French 48**, **Hoberg–Phillips TNIC-3**, and **out-of-sample Statistical Return Clusters** across **five independent facets**:

1. **Multi-Horizon & Out-of-Sample Return Comovement (CLS 2007):** Raw and market/factor-excess correlations across **1M, 3M, 1Y, 3Y, and 5Y** windows (daily & monthly), stratified by NYSE market-cap deciles and tested on **rolling `t -> t+1` out-of-sample** splits to prevent Table-6 statistical overfitting.
2. **Return Attribution & Portfolio Risk Control:** Monthly cross-sectional **Adjusted `R²`**, out-of-sample covariance forecasting accuracy, and **tracking-error volatility** reduction in hedged industry-neutral portfolios.
3. **Operating Fundamentals & Valuation Multiples (CLS Table 7; Bhojraj et al., 2003):** Within-group correlation of trailing 4-quarter sales growth (`GS4Q`), operating margin, and ROIC, plus cross-sectional `R²` explaining **EV/EBITDA, EV/Sales, and P/E dispersion**.
4. **Early Supply/Demand Shift Lead-Time:** Event-study and panel lead-lag tests evaluating whether filing-date changes in 10-K/10-Q text similarity (`Δs_ij,t`) and supply-chain language **lead** revenue/margin surprises and MSCI GICS reclassifications by **1–4 quarters**.
5. **Supply-Inelasticity & Peer-Separation Test (Client Strategy):** Verifying that Proposal 3's supply-bottleneck groupings capture distinct, actionable risk exposures orthogonal to Proposal 1's valuation peers and remain resilient over long holding horizons.

---

## 5. Team Charter & Attribution

### 5.1 Team Charter (Sydney, Matthew, Daniel)
- **Objective & Integrity:** Deliver a transparent, reproducible classification benchmark and short client memo; report negative or sector-contingent findings (e.g., Energy vs. Tech) honestly.
- **Repository & Coding Norms:** All code and deliverables live in GitHub (`SS1-ECON5560-AppliedEconProj1/Project2_Industry_Classification/` and the Spring project repo). Every teammate writes and commits code via clean PRs/branches; raw SEC HTML and price caches remain untracked.
- **Cadence & Decisions:** Weekly working sync *(exact day/time confirmed by team)* plus weekday async messaging (24-hour response norm); shared coding across data ingestion, NLP/XBRL modeling, and evaluation; major scope decisions decided by consensus (2-of-3 tie-break).
- **AI-Use Policy:** AI tools assist with SEC/XBRL parsing, debugging, and drafting; every quantitative result and table entry is verified by human-reviewed, executable code, and AI assistance is disclosed.

### 5.2 Attribution List (Proposal & Pilot)
- **Matthew:** Built the empirical pilot pipeline (`pilot/pilot_horse_race.py`), parsed the 2024 MSCI GICS hierarchy (`pilot/gics_hierarchy.csv`), ran the multi-horizon SEC 10-K & return horse race, and drafted this proposal.
- **Sydney:** Sourced and reviewed the core Chan, Lakonishok, & Swaminathan (2007) benchmark paper and GICS comparison context *(confirm additional review/edits with team before submission)*.
- **Daniel:** *(Confirm specific proposal review, benchmark framing, and Spring division of labor with team before submission.)*

---

## References
- Bhojraj, S., Lee, C. M. C., & Oler, D. K. (2003). What's My Line? A Comparison of Industry Classification Schemes for Capital Market Research. *Journal of Accounting Research*, 41(5), 745–774.
- Chan, L. K. C., Lakonishok, J., & Swaminathan, B. (2007). Industry Classifications and Return Comovement. *Financial Analysts Journal*, 63(6), 56–70.
- Fresard, L., Hoberg, G., & Phillips, G. (2020). Innovation Activities and Integration through Vertical Acquisitions. *Review of Financial Studies*, 33(7), 2937–2976.
- Hoberg, G., & Phillips, G. (2016). Text-Based Network Industries and Endogenous Product Differentiation. *Journal of Political Economy*, 124(5), 1423–1465.
- Hoberg, G., & Phillips, G. (2025). Scope, Scale and Competition: The 21st Century Firm. *Journal of Finance* (forthcoming / Data Library).
- MSCI & S&P Dow Jones Indices. (August 2024). *Global Industry Classification Standard (GICS®) Methodology*.
- Vamvourellis, D., Desai, D., Tóth, M., Mehta, D., Bhagat, S., & Pasquali, S. (2023). Company Similarity using Large Language Models. *arXiv:2308.08031*.
