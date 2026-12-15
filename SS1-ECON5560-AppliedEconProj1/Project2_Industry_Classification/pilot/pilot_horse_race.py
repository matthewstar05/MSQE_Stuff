#!/usr/bin/env python3
"""
Empirical Pilot Horse Race for ECON 5560 Project 2 Proposal
-----------------------------------------------------------
Compares incumbent discrete industry classifications (GICS 2/4/6/8-digit, SIC 2/3-digit)
against text-based 10-K Item 1 peer networks (Hoberg-Phillips TNIC-style, Top-k, Spectral
Clusters) and percentage-weighted multi-industry classifications (Soft-GICS OOF probabilities,
sparse calibrated percentage weights, and continuous cosine-weighted kernels) across multiple
return horizons (1Y, 3Y, 5Y; daily & monthly; raw & SPY-excess returns) within 3 S&P 500
sectors: Energy (10), Consumer Discretionary (25), and Information Technology (45).

Methodology follows:
  - Chan, Lakonishok, & Swaminathan (2007), Financial Analysts Journal 63(6): 56-70
  - Hoberg & Phillips (2016), Journal of Political Economy 124(5): 1423-1465
  - Vamvourellis et al. (2023), BlackRock AI Labs (arXiv:2308.08031)
"""

import os
import re
import io
import json
import time
import warnings
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, as_completed

import numpy as np
import pandas as pd
import requests
from bs4 import BeautifulSoup, XMLParsedAsHTMLWarning
from scipy import stats
from sklearn.cluster import SpectralClustering
from sklearn.decomposition import TruncatedSVD
from sklearn.feature_extraction.text import TfidfVectorizer, ENGLISH_STOP_WORDS
from sklearn.linear_model import LogisticRegression
from sklearn.metrics.pairwise import cosine_similarity
from sklearn.model_selection import StratifiedKFold

warnings.filterwarnings("ignore", category=XMLParsedAsHTMLWarning)

PILOT_DIR = Path(__file__).resolve().parent
GICS_CSV = PILOT_DIR / "gics_hierarchy.csv"
CACHE_DIR = Path(
    "/Users/star/.gemini/antigravity-cli/brain/e0585064-8290-48e6-a49e-557868494e87/scratch/pilot_cache"
)
CACHE_DIR.mkdir(parents=True, exist_ok=True)
(CACHE_DIR / "sec_sub").mkdir(exist_ok=True)
(CACHE_DIR / "sec_10k").mkdir(exist_ok=True)
(CACHE_DIR / "yf").mkdir(exist_ok=True)

SEC_HEADERS = {"User-Agent": "CalPolyMSQE/1.0 (msqe-research@calpoly.edu)"}
YF_HEADERS = {"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"}
TARGET_SECTORS = ["10", "25", "45"]  # Energy, Consumer Discretionary, Information Technology

# Fallback predecessor CIKs where a recent holding-company reincorporation hasn't filed a 10-K yet
FALLBACK_CIKS = {
    "XOM": "0000034088",  # Exxon Mobil Corp (predecessor to 2026 ExxonMobil Holdings Corp)
}

SEC_STOPWORDS = set(ENGLISH_STOP_WORDS).union({
    "item", "business", "company", "companies", "inc", "corp", "corporation",
    "llc", "ltd", "fiscal", "year", "ended", "december", "january", "february",
    "march", "april", "may", "june", "july", "august", "september", "october",
    "november", "form", "10", "sec", "report", "annual", "table", "contents",
    "part", "overview", "including", "include", "includes", "included", "certain",
    "also", "well", "such", "various", "many", "new", "use", "used", "using",
    "provide", "provides", "provided", "offer", "offers", "offered", "operate",
    "operates", "operating", "operations", "result", "results", "believe",
    "believes", "expect", "expects", "primarily", "approximately", "million",
    "billion", "percent", "based", "related", "general", "united", "states",
    "u", "s", "significant", "significantly", "ability", "subject", "accordance",
    "pursuant", "factors", "risk", "available", "website", "www", "http", "https",
    "com", "information", "forward", "looking", "statements", "properties",
})


def norm_name(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", " ", str(s).lower()).strip()


def load_universe() -> pd.DataFrame:
    cache_path = CACHE_DIR / "sp500_3sectors.csv"
    if cache_path.exists():
        return pd.read_csv(cache_path, dtype={"cik": str, "gics8": str, "gics6": str, "gics4": str, "gics2": str})

    gics = pd.read_csv(GICS_CSV, dtype=str)
    name_to_row = {norm_name(r["sub_industry"]): r for _, r in gics.iterrows()}

    r = requests.get("https://en.wikipedia.org/wiki/List_of_S%26P_500_companies", headers=SEC_HEADERS, timeout=20)
    r.raise_for_status()
    sp500 = pd.read_html(io.StringIO(r.text))[0]
    sp500["cik"] = sp500["CIK"].astype(str).str.zfill(10)
    sp500["gics8"] = sp500["GICS Sub-Industry"].map(lambda s: name_to_row[norm_name(s)]["gics8"])
    sp500["gics6"] = sp500["gics8"].str[:6]
    sp500["gics4"] = sp500["gics8"].str[:4]
    sp500["gics2"] = sp500["gics8"].str[:2]
    sp500["gics6_name"] = sp500["gics8"].map(lambda c: gics.loc[gics["gics8"] == c, "industry"].iloc[0])
    sp500["gics4_name"] = sp500["gics8"].map(lambda c: gics.loc[gics["gics8"] == c, "industry_group"].iloc[0])

    sub = sp500[sp500["gics2"].isin(TARGET_SECTORS)].copy()
    sub = sub.drop_duplicates(subset=["cik"]).reset_index(drop=True)
    sub = sub.rename(columns={
        "Symbol": "symbol",
        "Security": "security",
        "GICS Sector": "gics2_name",
        "GICS Sub-Industry": "gics8_name",
    })
    cols = ["symbol", "security", "cik", "gics2", "gics2_name", "gics4", "gics4_name", "gics6", "gics6_name", "gics8", "gics8_name"]
    sub = sub[cols]
    sub.to_csv(cache_path, index=False)
    return sub


def extract_item1(html: str) -> str:
    soup = BeautifulSoup(html, "lxml")
    for tag in soup.find_all(["ix:header", "ix:hidden", "script", "style"]):
        tag.decompose()
    # Insert newlines ONLY at block boundaries so inline <span> tags inside words/headings stay joined
    for blk in soup.find_all(["p", "div", "tr", "li", "h1", "h2", "h3", "h4", "h5", "h6", "br", "hr"]):
        blk.insert_before("\n")
    for td in soup.find_all(["td", "th"]):
        td.insert_before(" ")
    text = soup.get_text("")
    text = re.sub(r"[ \t\xa0\r]+", " ", text)
    text = re.sub(r"\n[ \t]+", "\n", text)
    text = re.sub(r"\n+", "\n", text)

    # Support: "Item 1. Business", "Items 1. and 2. Business and Properties", "ITEM I. BUSINESS", "Item 1:"
    pat_start_biz = re.compile(
        r"(?im)^[^\w\n]{0,4}items?\s+(?:1|i)(?:\.?\s*(?:and|,|&)\s*(?:2|ii))?\b[\.\:\-\—\–\s]*(?:\n\s*)?business\b"
    )
    pat_start_short = re.compile(
        r"(?im)^[^\w\n]{0,4}items?\s+(?:1|i)(?:\.?\s*(?:and|,|&)\s*(?:2|ii))?\b[\.\:\-\—\–\s]*$"
    )
    pat_end_rf = re.compile(
        r"(?im)^[^\w\n]{0,4}item\s+(?:1\s*a|i\s*a|2|ii)\b[\.\:\-\—\–\s]*(?:\n\s*)?(?:risk\s+factors|properties|unresolved)\b"
    )
    pat_end_short = re.compile(
        r"(?im)^[^\w\n]{0,4}item\s+(?:1\s*a|i\s*a)\b[\.\:\-\—\–\s]*$"
    )

    starts_biz = [m.start() for m in pat_start_biz.finditer(text)]
    starts_short = [m.start() for m in pat_start_short.finditer(text)]
    starts = starts_biz + starts_short
    ends = sorted(set(
        [m.start() for m in pat_end_rf.finditer(text)] + [m.start() for m in pat_end_short.finditer(text)]
    ))

    def best_span(start_list):
        best = ""
        for s in sorted(set(start_list)):
            cand_ends = [e for e in ends if e > s + 1200]
            if not cand_ends:
                continue
            e = cand_ends[0]
            chunk = text[s:e]
            head_flat = chunk[:700].replace("\n", " ")
            # Skip TOC chunks
            if re.search(r"(?i)item\s+1a.*item\s+1b.*item\s+2", head_flat) or re.search(r"(?i)item\s+1a.*item\s+2.*item\s+3", head_flat):
                continue
            if len(chunk) < 280000 and len(chunk) > len(best):
                best = chunk
        return best

    best = best_span(starts_biz)
    if len(best.split()) < 250:
        best2 = best_span(starts)
        if len(best2) > len(best):
            best = best2

    # Fallback: inline match
    if len(best.split()) < 250:
        for m1 in re.finditer(r"(?i)\bitems?\s+1(?:\s+and\s+2)?\.\s*business\b", text):
            s = m1.start()
            m2 = re.search(r"(?i)\bitem\s+1a\.\s*risk\s+factors\b", text[s + 1200:])
            if m2:
                chunk = text[s:s + 1200 + m2.start()]
                head_flat = chunk[:700].replace("\n", " ")
                if not re.search(r"(?i)item\s+1a.*item\s+2", head_flat) and len(chunk) < 280000 and len(chunk) > len(best):
                    best = chunk
    return best


def fetch_sec_for_firm(row):
    sym, cik = row["symbol"], row["cik"]
    eff_cik = FALLBACK_CIKS.get(sym, cik)
    sub_cache = CACHE_DIR / "sec_sub" / f"{eff_cik}.json"
    txt_cache = CACHE_DIR / "sec_10k" / f"{eff_cik}.txt"

    if sub_cache.exists():
        sub = json.loads(sub_cache.read_text())
    else:
        time.sleep(0.14)
        resp = requests.get(f"https://data.sec.gov/submissions/CIK{eff_cik}.json", headers=SEC_HEADERS, timeout=20)
        resp.raise_for_status()
        sub = resp.json()
        sub_cache.write_text(json.dumps({"sic": sub.get("sic"), "sicDescription": sub.get("sicDescription"), "filings": sub.get("filings")}))

    sic = str(sub.get("sic") or "").zfill(4)
    sic_desc = sub.get("sicDescription") or ""

    if txt_cache.exists() and len(txt_cache.read_text().split()) >= 250:
        item1 = txt_cache.read_text()
        meta_path = CACHE_DIR / "sec_10k" / f"{eff_cik}_meta.json"
        fdate = json.loads(meta_path.read_text()).get("filingDate", "") if meta_path.exists() else ""
        return sym, cik, sic, sic_desc, fdate, item1

    recent = sub["filings"]["recent"]
    idxs = [i for i, f in enumerate(recent["form"]) if f == "10-K"]
    fdate, item1 = "", ""
    if idxs:
        idx = idxs[0]
        acc = recent["accessionNumber"][idx].replace("-", "")
        doc = recent["primaryDocument"][idx]
        fdate = recent["filingDate"][idx]
        url = f"https://www.sec.gov/Archives/edgar/data/{int(eff_cik)}/{acc}/{doc}"
        time.sleep(0.14)
        r_doc = requests.get(url, headers=SEC_HEADERS, timeout=30)
        if r_doc.status_code == 200:
            item1 = extract_item1(r_doc.text)
    txt_cache.write_text(item1)
    (CACHE_DIR / "sec_10k" / f"{eff_cik}_meta.json").write_text(json.dumps({"filingDate": fdate}))
    return sym, cik, sic, sic_desc, fdate, item1


def fetch_yf_prices(sym: str, interval: str, range_str: str) -> pd.Series:
    yf_sym = sym.replace(".", "-")
    cache_path = CACHE_DIR / "yf" / f"{yf_sym}_{interval}_{range_str}.json"
    if cache_path.exists():
        data = json.loads(cache_path.read_text())
    else:
        time.sleep(0.05)
        url = f"https://query1.finance.yahoo.com/v8/finance/chart/{yf_sym}?range={range_str}&interval={interval}"
        r = requests.get(url, headers=YF_HEADERS, timeout=20)
        if r.status_code != 200:
            return pd.Series(dtype=float)
        data = r.json()
        cache_path.write_text(json.dumps(data))
    try:
        res = data["chart"]["result"][0]
        ts = res["timestamp"]
        adj = res["indicators"]["adjclose"][0]["adjclose"]
        idx = pd.to_datetime(ts, unit="s", utc=True).tz_convert(None).normalize()
        if interval == "1mo":
            idx = idx.to_period("M").to_timestamp("M")
        s = pd.Series(adj, index=idx, dtype=float).dropna()
        s = s[~s.index.duplicated(keep="last")]
        return s
    except Exception:
        return pd.Series(dtype=float)


def eval_discrete_correlation(corr_mat: np.ndarray, labels: np.ndarray, min_group_size: int = 3):
    """Exact Chan, Lakonishok, & Swaminathan (2007) Eqs. (1)-(4)."""
    counts = pd.Series(labels).value_counts()
    valid_groups = set(counts[counts >= min_group_size].index)
    valid_idx = [i for i, lb in enumerate(labels) if pd.notna(lb) and str(lb) != "" and lb in valid_groups]
    if len(valid_idx) < 10 or len(valid_groups) < 2:
        return None

    within_i, outside_i = [], []
    for i in valid_idx:
        li = labels[i]
        in_peers = [j for j in valid_idx if j != i and labels[j] == li]
        out_peers = [j for j in valid_idx if j != i and labels[j] != li]
        if not in_peers or not out_peers:
            continue
        within_i.append(np.nanmean(corr_mat[i, in_peers]))
        outside_i.append(np.nanmean(corr_mat[i, out_peers]))

    within_i = np.array(within_i)
    outside_i = np.array(outside_i)
    t_stat, p_val = stats.ttest_rel(within_i, outside_i)
    total_pairs = len(valid_idx) * (len(valid_idx) - 1)
    linked_pairs = sum(1 for i in valid_idx for j in valid_idx if i != j and labels[i] == labels[j])
    return {
        "n_firms": len(valid_idx),
        "n_groups": len(valid_groups),
        "pair_density": linked_pairs / total_pairs,
        "within": float(np.mean(within_i)),
        "outside": float(np.mean(outside_i)),
        "diff": float(np.mean(within_i - outside_i)),
        "t_stat": float(t_stat),
        "p_val": float(p_val),
    }


def eval_network_correlation(corr_mat: np.ndarray, adj_mat: np.ndarray):
    n = corr_mat.shape[0]
    within_i, outside_i = [], []
    linked = 0
    total = n * (n - 1)
    for i in range(n):
        in_peers = [j for j in range(n) if j != i and adj_mat[i, j] > 0]
        out_peers = [j for j in range(n) if j != i and adj_mat[i, j] == 0]
        linked += len(in_peers)
        if not in_peers or not out_peers:
            continue
        within_i.append(np.nanmean(corr_mat[i, in_peers]))
        outside_i.append(np.nanmean(corr_mat[i, out_peers]))
    within_i = np.array(within_i)
    outside_i = np.array(outside_i)
    t_stat, p_val = stats.ttest_rel(within_i, outside_i)
    return {
        "n_firms": len(within_i),
        "n_groups": np.nan,
        "pair_density": linked / total,
        "within": float(np.mean(within_i)),
        "outside": float(np.mean(outside_i)),
        "diff": float(np.mean(within_i - outside_i)),
        "t_stat": float(t_stat),
        "p_val": float(p_val),
    }


def eval_weighted_correlation(corr_mat: np.ndarray, overlap_mat: np.ndarray):
    n = corr_mat.shape[0]
    within_i, outside_i = [], []
    for i in range(n):
        mask = np.arange(n) != i
        w_in = np.clip(overlap_mat[i, mask], 0.0, 1.0)
        w_out = 1.0 - w_in
        r = corr_mat[i, mask]
        if w_in.sum() <= 1e-9 or w_out.sum() <= 1e-9:
            continue
        within_i.append(np.sum(w_in * r) / np.sum(w_in))
        outside_i.append(np.sum(w_out * r) / np.sum(w_out))
    within_i = np.array(within_i)
    outside_i = np.array(outside_i)
    t_stat, p_val = stats.ttest_rel(within_i, outside_i)
    mean_density = float((np.sum(overlap_mat) - np.trace(overlap_mat)) / (n * (n - 1)))
    return {
        "n_firms": len(within_i),
        "n_groups": np.nan,
        "pair_density": mean_density,
        "within": float(np.mean(within_i)),
        "outside": float(np.mean(outside_i)),
        "diff": float(np.mean(within_i - outside_i)),
        "t_stat": float(t_stat),
        "p_val": float(p_val),
    }


def sharpen_weights(w: np.ndarray, gamma: float = 2.5, min_thresh: float = 0.08) -> np.ndarray:
    """Power-calibrate and prune tiny background probabilities while keeping multi-industry splits."""
    w_p = np.power(np.clip(w, 0.0, 1.0), gamma)
    w_p = w_p / np.maximum(1e-12, w_p.sum(axis=1, keepdims=True))
    # Prune entries below min_thresh unless doing so removes all entries
    row_max = w_p.max(axis=1, keepdims=True)
    keep = (w_p >= min_thresh) | (w_p >= row_max - 1e-9)
    w_sp = np.where(keep, w_p, 0.0)
    w_sp = w_sp / np.maximum(1e-12, w_sp.sum(axis=1, keepdims=True))
    return w_sp


def eval_cross_sectional_r2(ret_df: pd.DataFrame, feature_mat: np.ndarray, valid_mask: np.ndarray = None):
    if valid_mask is None:
        valid_mask = np.ones(feature_mat.shape[0], dtype=bool)
    X = feature_mat[valid_mask]
    keep_cols = np.sum(np.abs(X), axis=0) > 1e-9
    X = X[:, keep_cols]
    n_obs = X.shape[0]
    X_design = np.column_stack([np.ones(n_obs), X[:, :-1]])
    rank = np.linalg.matrix_rank(X_design)
    df_model = rank - 1

    r2_list, adj_r2_list = [], []
    sub_ret = ret_df.iloc[:, valid_mask]
    for _, row in sub_ret.iterrows():
        y = row.values.astype(float)
        if np.any(np.isnan(y)):
            continue
        beta, _, _, _ = np.linalg.lstsq(X_design, y, rcond=None)
        y_hat = X_design @ beta
        ss_res = np.sum((y - y_hat) ** 2)
        ss_tot = np.sum((y - np.mean(y)) ** 2)
        if ss_tot <= 1e-12:
            continue
        r2 = 1.0 - ss_res / ss_tot
        adj_r2 = 1.0 - (1.0 - r2) * (n_obs - 1) / max(1, n_obs - 1 - df_model)
        r2_list.append(r2)
        adj_r2_list.append(adj_r2)
    return float(np.mean(r2_list)), float(np.mean(adj_r2_list)), int(df_model)


def main():
    t0 = time.time()
    print("1. Loading S&P 500 3-sector universe (GICS 10, 25, 45)...")
    univ = load_universe()
    print(f"   Loaded {len(univ)} unique CIK firms.")

    print("2. Fetching SEC EDGAR SIC codes and latest 10-K Item 1 Business texts...")
    sec_rows = []
    with ThreadPoolExecutor(max_workers=4) as ex:
        futs = [ex.submit(fetch_sec_for_firm, r) for _, r in univ.iterrows()]
        for fut in as_completed(futs):
            sec_rows.append(fut.result())
    sec_df = pd.DataFrame(sec_rows, columns=["symbol", "cik", "sic", "sic_desc", "filing_date", "item1_text"])
    sec_df["sic2"] = sec_df["sic"].str[:2]
    sec_df["sic3"] = sec_df["sic"].str[:3]
    sec_df["item1_words"] = sec_df["item1_text"].str.split().str.len().fillna(0).astype(int)
    df = univ.merge(sec_df, on=["symbol", "cik"], how="left")
    print(f"   10-K Item 1 extracted. Median words: {df['item1_words'].median():.0f}, <250 words: {(df['item1_words'] < 250).sum()}")

    print("3. Fetching 5Y monthly & daily stock returns from Yahoo Finance (incl. SPY)...")
    tickers = list(df["symbol"]) + ["SPY"]
    mo_prices, d_prices = {}, {}
    with ThreadPoolExecutor(max_workers=8) as ex:
        mo_futs = {ex.submit(fetch_yf_prices, s, "1mo", "6y"): s for s in tickers}
        d_futs = {ex.submit(fetch_yf_prices, s, "1d", "5y"): s for s in tickers}
        for fut in as_completed(mo_futs):
            mo_prices[mo_futs[fut]] = fut.result()
        for fut in as_completed(d_futs):
            d_prices[d_futs[fut]] = fut.result()

    mo_df = pd.DataFrame(mo_prices).sort_index()
    d_df = pd.DataFrame(d_prices).sort_index()
    mo_ret = mo_df.pct_change().dropna(how="all")
    last_complete_mo = mo_ret.index[mo_ret.notna().mean(axis=1) > 0.90][-1]
    mo_ret = mo_ret.loc[:last_complete_mo].tail(60)
    d_ret = d_df.pct_change().dropna(how="all")
    last_complete_d = d_ret.index[d_ret.notna().mean(axis=1) > 0.90][-1]
    d_ret = d_ret.loc[:last_complete_d]

    valid_syms = []
    for _, r in df.iterrows():
        s = r["symbol"]
        if r["item1_words"] < 250:
            continue
        if s not in mo_ret.columns or mo_ret[s].isna().sum() > 0:
            continue
        if s not in d_ret.columns or d_ret[s].tail(1250).isna().sum() > 30:
            continue
        valid_syms.append(s)

    df = df[df["symbol"].isin(valid_syms)].sort_values("symbol").reset_index(drop=True)
    syms = list(df["symbol"])
    n_firms = len(syms)
    print(f"   Common valid evaluation universe: {n_firms} firms across 3 sectors.")
    print(f"   Sector breakdown: {df['gics2'].value_counts().to_dict()}")

    spy_mo = mo_ret["SPY"]
    spy_d = d_ret["SPY"]
    firm_mo_raw = mo_ret[syms]
    firm_mo_ex = firm_mo_raw.sub(spy_mo, axis=0)
    firm_d_raw = d_ret[syms]
    firm_d_ex = firm_d_raw.sub(spy_d, axis=0)

    print("4. Building 10-K Item 1 TF-IDF vectors, TNIC network, Spectral Clusters, and Soft Percentage Weights...")
    vec = TfidfVectorizer(
        stop_words=list(SEC_STOPWORDS),
        ngram_range=(1, 2),
        min_df=3,
        max_df=0.80,
        sublinear_tf=True,
        max_features=12000,
    )
    X_tfidf = vec.fit_transform(df["item1_text"])
    sim_mat = cosine_similarity(X_tfidf)
    np.fill_diagonal(sim_mat, 1.0)

    g6_res = eval_discrete_correlation(np.corrcoef(firm_mo_raw.T), df["gics6"].values, min_group_size=3)
    g8_res = eval_discrete_correlation(np.corrcoef(firm_mo_raw.T), df["gics8"].values, min_group_size=3)
    target_d6 = g6_res["pair_density"]
    target_d8 = g8_res["pair_density"]

    off_diag = sim_mat[~np.eye(n_firms, dtype=bool)]
    tau_6 = np.quantile(off_diag, 1.0 - target_d6)
    tau_8 = np.quantile(off_diag, 1.0 - target_d8)
    adj_tnic_d6 = (sim_mat >= tau_6).astype(int)
    adj_tnic_d8 = (sim_mat >= tau_8).astype(int)
    np.fill_diagonal(adj_tnic_d6, 0)
    np.fill_diagonal(adj_tnic_d8, 0)

    adj_top5 = np.zeros((n_firms, n_firms), dtype=int)
    adj_top10 = np.zeros((n_firms, n_firms), dtype=int)
    for i in range(n_firms):
        order = np.argsort(-sim_mat[i])
        peers = [j for j in order if j != i]
        adj_top5[i, peers[:5]] = 1
        adj_top10[i, peers[:10]] = 1

    k_g6 = g6_res["n_groups"]
    k_g8 = g8_res["n_groups"]
    aff = np.clip(sim_mat, 0.0, 1.0)
    spec_k6 = SpectralClustering(n_clusters=k_g6, affinity="precomputed", random_state=42).fit_predict(aff)
    spec_k8 = SpectralClustering(n_clusters=k_g8, affinity="precomputed", random_state=42).fit_predict(aff)

    # Alternative Proposal 1: Soft Percentage-Weighted Multi-Industry Vector (OOF 5-fold CV, zero leakage)
    skf2 = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)
    w_soft_g2 = np.zeros((n_firms, 3))
    g2_classes = sorted(df["gics2"].unique())
    y_g2 = df["gics2"].values
    for tr, te in skf2.split(X_tfidf, y_g2):
        clf = LogisticRegression(C=3.0, max_iter=1000, class_weight="balanced", random_state=42)
        clf.fit(X_tfidf[tr], y_g2[tr])
        probs = clf.predict_proba(X_tfidf[te])
        for ci, c_name in enumerate(clf.classes_):
            w_soft_g2[te, g2_classes.index(c_name)] = probs[:, ci]

    g6_counts = df["gics6"].value_counts()
    g6_cv_classes = sorted(g6_counts[g6_counts >= 5].index)
    mask_g6_cv = df["gics6"].isin(g6_cv_classes).values
    w_soft_g6 = np.zeros((n_firms, len(g6_cv_classes)))
    skf6 = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)
    sub_idx = np.where(mask_g6_cv)[0]
    y_g6_sub = df.loc[mask_g6_cv, "gics6"].values
    for tr_s, te_s in skf6.split(X_tfidf[sub_idx], y_g6_sub):
        clf = LogisticRegression(C=4.0, max_iter=1000, class_weight="balanced", random_state=42)
        clf.fit(X_tfidf[sub_idx[tr_s]], y_g6_sub[tr_s])
        probs = clf.predict_proba(X_tfidf[sub_idx[te_s]])
        for ci, c_name in enumerate(clf.classes_):
            w_soft_g6[sub_idx[te_s], g6_cv_classes.index(c_name)] = probs[:, ci]
    if (~mask_g6_cv).sum() > 0:
        clf_full = LogisticRegression(C=4.0, max_iter=1000, class_weight="balanced", random_state=42)
        clf_full.fit(X_tfidf[sub_idx], y_g6_sub)
        probs_rem = clf_full.predict_proba(X_tfidf[~mask_g6_cv])
        for ci, c_name in enumerate(clf_full.classes_):
            w_soft_g6[~mask_g6_cv, g6_cv_classes.index(c_name)] = probs_rem[:, ci]

    # Sparse percentage-weighted vectors (gamma=2.5, floor=8%)
    w_soft_g2_sp = sharpen_weights(w_soft_g2, gamma=2.5, min_thresh=0.08)
    w_soft_g6_sp = sharpen_weights(w_soft_g6, gamma=2.5, min_thresh=0.08)

    def cosine_overlap(W):
        nrm = np.linalg.norm(W, axis=1, keepdims=True)
        return (W @ W.T) / np.maximum(1e-12, nrm @ nrm.T)

    ov_soft_g2 = cosine_overlap(w_soft_g2)
    ov_soft_g6 = cosine_overlap(w_soft_g6)
    ov_soft_g2_sp = cosine_overlap(w_soft_g2_sp)
    ov_soft_g6_sp = cosine_overlap(w_soft_g6_sp)

    # Continuous Text Kernel (Hoberg-Phillips score kernel above median background)
    med_sim = np.quantile(off_diag, 0.70)
    ov_text_kern = np.power(np.clip((sim_mat - med_sim) / (1.0 - med_sim), 0.0, 1.0), 1.0)
    np.fill_diagonal(ov_text_kern, 1.0)

    print("5. Running multi-horizon horse race...")
    horizons = [
        ("5Y Monthly", firm_mo_raw.tail(60), firm_mo_ex.tail(60)),
        ("3Y Monthly", firm_mo_raw.tail(36), firm_mo_ex.tail(36)),
        ("5Y Daily", firm_d_raw.tail(1250), firm_d_ex.tail(1250)),
        ("3Y Daily", firm_d_raw.tail(750), firm_d_ex.tail(750)),
        ("1Y Daily", firm_d_raw.tail(252), firm_d_ex.tail(252)),
    ]

    all_rows = []
    for h_name, r_raw_df, r_ex_df in horizons:
        for ret_type, ret_df in [("Raw", r_raw_df), ("Excess (vs SPY)", r_ex_df)]:
            cmat = np.corrcoef(ret_df.fillna(0.0).T)
            models = [
                ("GICS-2 (Sector)", eval_discrete_correlation(cmat, df["gics2"].values, 3)),
                ("GICS-4 (Ind. Group)", eval_discrete_correlation(cmat, df["gics4"].values, 3)),
                ("GICS-6 (Industry)", eval_discrete_correlation(cmat, df["gics6"].values, 3)),
                ("GICS-8 (Sub-Industry)", eval_discrete_correlation(cmat, df["gics8"].values, 3)),
                ("SIC-2 (EDGAR)", eval_discrete_correlation(cmat, df["sic2"].values, 3)),
                ("SIC-3 (EDGAR)", eval_discrete_correlation(cmat, df["sic3"].values, 3)),
                ("Text TNIC (GICS-6 density)", eval_network_correlation(cmat, adj_tnic_d6)),
                ("Text TNIC (GICS-8 density)", eval_network_correlation(cmat, adj_tnic_d8)),
                ("Text Top-10 Peers", eval_network_correlation(cmat, adj_top10)),
                ("Text Top-5 Peers", eval_network_correlation(cmat, adj_top5)),
                (f"Text Spectral (K={k_g6})", eval_discrete_correlation(cmat, spec_k6, 2)),
                (f"Text Spectral (K={k_g8})", eval_discrete_correlation(cmat, spec_k8, 2)),
                ("Text Kernel (%-Wtd Cont.)", eval_weighted_correlation(cmat, ov_text_kern)),
                ("Soft-GICS2-Sparse (%-Wtd)", eval_weighted_correlation(cmat, ov_soft_g2_sp)),
                ("Soft-GICS6-Sparse (%-Wtd)", eval_weighted_correlation(cmat, ov_soft_g6_sp)),
            ]
            for m_name, res in models:
                if res is None:
                    continue
                all_rows.append({"horizon": h_name, "return_type": ret_type, "model": m_name, **res})

    res_df = pd.DataFrame(all_rows)
    res_df.to_csv(PILOT_DIR / "horse_race_metrics.csv", index=False)

    print("6. Computing cross-sectional monthly return attribution R^2...")
    g2_oh = pd.get_dummies(df["gics2"]).values.astype(float)
    g4_oh = pd.get_dummies(df["gics4"]).values.astype(float)
    g6_counts_all = df["gics6"].value_counts()
    g6_valid = df["gics6"].isin(g6_counts_all[g6_counts_all >= 3].index).values
    g6_oh = pd.get_dummies(df["gics6"]).values.astype(float)
    g8_counts_all = df["gics8"].value_counts()
    g8_valid = df["gics8"].isin(g8_counts_all[g8_counts_all >= 3].index).values
    g8_oh = pd.get_dummies(df["gics8"]).values.astype(float)
    sic3_counts = df["sic3"].value_counts()
    sic3_valid = df["sic3"].isin(sic3_counts[sic3_counts >= 3].index).values
    sic3_oh = pd.get_dummies(df["sic3"]).values.astype(float)
    spec6_oh = pd.get_dummies(spec_k6).values.astype(float)
    spec8_oh = pd.get_dummies(spec_k8).values.astype(float)

    r2_rows = []
    for h_label, mo_sub in [("5Y Monthly (60m)", firm_mo_raw.tail(60)), ("3Y Monthly (36m)", firm_mo_raw.tail(36)), ("1Y Monthly (12m)", firm_mo_raw.tail(12))]:
        for name, mat, mask in [
            ("GICS-2 (Sector)", g2_oh, None),
            ("GICS-4 (Ind. Group)", g4_oh, None),
            ("GICS-6 (Industry, >=3)", g6_oh, g6_valid),
            ("GICS-8 (Sub-Industry, >=3)", g8_oh, g8_valid),
            ("SIC-3 (EDGAR, >=3)", sic3_oh, sic3_valid),
            (f"Text Spectral (K={k_g6})", spec6_oh, None),
            (f"Text Spectral (K={k_g8})", spec8_oh, None),
            ("Soft-GICS2 (%-Weighted)", w_soft_g2, None),
            ("Soft-GICS2-Sparse (%-Wtd)", w_soft_g2_sp, None),
            ("Soft-GICS6 (%-Weighted)", w_soft_g6, None),
            ("Soft-GICS6-Sparse (%-Wtd)", w_soft_g6_sp, None),
        ]:
            r2, adj_r2, df_m = eval_cross_sectional_r2(mo_sub, mat, mask)
            r2_rows.append({"horizon": h_label, "model": name, "df_model": df_m, "mean_r2": r2, "mean_adj_r2": adj_r2})

    r2_df = pd.DataFrame(r2_rows)
    r2_df.to_csv(PILOT_DIR / "return_attribution_r2.csv", index=False)

    print("7. Computing sector-by-sector breakdown...")
    c_mo5_raw = np.corrcoef(firm_mo_raw.tail(60).T)
    c_mo5_ex = np.corrcoef(firm_mo_ex.tail(60).T)
    sec_rows = []
    for g2_code, g2_label in [("10", "Energy (10)"), ("25", "Consumer Discretionary (25)"), ("45", "Information Technology (45)")]:
        idx_s = df.index[df["gics2"] == g2_code].tolist()
        for ret_label, cmat in [("5Y Monthly Raw", c_mo5_raw), ("5Y Monthly Excess", c_mo5_ex)]:
            row_dict = {"sector": g2_label, "n_firms": len(idx_s), "return_type": ret_label}
            for col_name, lbl_arr in [("GICS4", df["gics4"].values), ("GICS6", df["gics6"].values), ("GICS8", df["gics8"].values)]:
                vals = []
                for i in idx_s:
                    peers = [j for j in range(n_firms) if j != i and lbl_arr[j] == lbl_arr[i]]
                    if len(peers) >= 2:
                        vals.append(np.nanmean(cmat[i, peers]))
                row_dict[col_name] = float(np.mean(vals)) if vals else np.nan
            vals_tnic = [np.nanmean(cmat[i, [j for j in range(n_firms) if j != i and adj_tnic_d6[i, j] == 1]])
                         for i in idx_s if adj_tnic_d6[i].sum() > 0]
            row_dict["TNIC_G6"] = float(np.mean(vals_tnic)) if vals_tnic else np.nan
            vals_top5 = [np.nanmean(cmat[i, [j for j in range(n_firms) if j != i and adj_top5[i, j] == 1]])
                         for i in idx_s]
            row_dict["Text_Top5"] = float(np.mean(vals_top5))
            vals_soft = []
            for i in idx_s:
                mask = np.arange(n_firms) != i
                w = np.clip(ov_soft_g6_sp[i, mask], 0.0, 1.0)
                vals_soft.append(np.sum(w * cmat[i, mask]) / np.sum(w))
            row_dict["Soft_GICS6_Sparse"] = float(np.mean(vals_soft))
            sec_rows.append(row_dict)
    sec_break_df = pd.DataFrame(sec_rows)
    sec_break_df.to_csv(PILOT_DIR / "sector_breakdown.csv", index=False)

    print("8. Exporting multi-segment diagnostic examples...")
    diag_syms = ["AMZN", "TSLA", "NVDA", "MSFT", "AAPL", "IBM", "ORCL", "XOM", "COP", "SLB", "FSLR"]
    g6_code_to_name = dict(zip(df["gics6"], df["gics6_name"]))
    diag_rows = []
    for s in diag_syms:
        if s not in syms:
            continue
        i = syms.index(s)
        order = [j for j in np.argsort(-sim_mat[i]) if j != i][:5]
        top_peers = ", ".join([f"{syms[j]} ({df.loc[j, 'gics2']}/{df.loc[j, 'gics6_name'][:18]}: {sim_mat[i, j]:.2f})" for j in order])
        top_g6_idx = np.argsort(-w_soft_g6_sp[i])[:3]
        soft_g6_str = "; ".join([
            f"{g6_code_to_name.get(g6_cv_classes[k], g6_cv_classes[k])}: {100*w_soft_g6_sp[i, k]:.1f}%"
            for k in top_g6_idx if w_soft_g6_sp[i, k] > 0.005
        ])
        diag_rows.append({
            "symbol": s,
            "security": df.loc[i, "security"],
            "gics2": df.loc[i, "gics2_name"],
            "gics8": df.loc[i, "gics8_name"],
            "sic": f"{df.loc[i, 'sic']} ({df.loc[i, 'sic_desc']})",
            "pct_energy_10": round(100 * w_soft_g2_sp[i, g2_classes.index("10")], 1),
            "pct_cons_disc_25": round(100 * w_soft_g2_sp[i, g2_classes.index("25")], 1),
            "pct_info_tech_45": round(100 * w_soft_g2_sp[i, g2_classes.index("45")], 1),
            "top_soft_gics6_sparse": soft_g6_str,
            "top5_10k_peers": top_peers,
        })
    diag_df = pd.DataFrame(diag_rows)
    diag_df.to_csv(PILOT_DIR / "sample_soft_weights.csv", index=False)

    summary = {
        "n_universe_sp500_3sec": int(len(univ)),
        "n_valid_common": int(n_firms),
        "sectors": df["gics2_name"].value_counts().to_dict(),
        "monthly_window": [mo_ret.index[0].strftime("%Y-%m"), mo_ret.index[-1].strftime("%Y-%m"), int(len(mo_ret))],
        "daily_window": [d_ret.index[0].strftime("%Y-%m-%d"), d_ret.index[-1].strftime("%Y-%m-%d"), int(len(d_ret))],
        "tau_tnic_g6": float(tau_6),
        "tau_tnic_g8": float(tau_8),
        "k_g6": int(k_g6),
        "k_g8": int(k_g8),
        "elapsed_sec": round(time.time() - t0, 2),
    }
    (PILOT_DIR / "results_summary.json").write_text(json.dumps(summary, indent=2))

    print("\n=== SUMMARY ===")
    print(json.dumps(summary, indent=2))
    print("\n--- 5Y Monthly Horse Race ---")
    print(res_df[res_df["horizon"] == "5Y Monthly"].to_string(index=False))
    print("\n--- 1Y Daily Horse Race ---")
    print(res_df[res_df["horizon"] == "1Y Daily"].to_string(index=False))
    print("\n--- Return Attribution R^2 ---")
    print(r2_df.to_string(index=False))
    print("\n--- Sector Breakdown ---")
    print(sec_break_df.to_string(index=False))
    print("\n--- Sample Soft Multi-Sector Weights (Sparse) ---")
    print(diag_df[["symbol", "gics2", "pct_energy_10", "pct_cons_disc_25", "pct_info_tech_45", "top_soft_gics6_sparse"]].to_string(index=False))


if __name__ == "__main__":
    main()
