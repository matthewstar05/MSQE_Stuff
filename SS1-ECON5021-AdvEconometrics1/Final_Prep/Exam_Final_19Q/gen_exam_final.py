#!/usr/bin/env python3
"""Generate Final_Prep/Exam_Final_19Q practice files (R practice files, solution keys, LaTeX bodies) for the
19-question 'ECON 5021 Final Data Analysis SAMPLE 26121000001'. Run from Final_Prep/Exam_Final_19Q/."""
import os

OUT = os.path.dirname(os.path.abspath(__file__))
TEX = os.path.join(OUT, "tex")
os.makedirs(TEX, exist_ok=True)

CONCL = [
 "We cannot reject the null hypothesis at the 10% significance level.",
 "We can reject the null hypothesis at the 10% significance level, but not at 5%.",
 "We can reject the null hypothesis at the 5% significance level, but not at 1%.",
 "We can reject the null hypothesis at the 1% significance level, but not at 0.1%.",
 "We can reject the null hypothesis at the 0.1% significance level.",
]
NUMW = ["one","two","three","four","five","six","seven","eight","nine","ten"]

V = {}
V["original"] = dict(
  label="Original sample", src="transcribed",
  sub=None, x4="male", hc_beta="1",
  fe_terms=["d88","d89","grant","grant_1","log(sales)","log(employ)"], fe_years="from 1987 to 1989",
  sid="FPIC1", sdesc="real private fixed investment", end="2025-12-31", h0="0.47",
  a="2.1", xs=["0.55","0.35","0.67","0.68","0.65"], th0="0.7",
  X=["0.45","0.09","0.80","1.19","0.19","0.07"], l0="0.86", lam0="1.8",
  opts={
   1:(["0.2395","0.1297","0.1718","0.0863","0.2218"],"c"),
   2:(["0.01357","0.02087","0.02510","0.03096","None of the above"],"b"),
   3:(CONCL,"e"),
   4:(["0.07396","0.06695","0.05038","0.06295","None of the above"],"a"),
   5:(["0.2570","0.1476","0.2131","0.1145","0.2364"],"c"),
   6:(["0.1694","0.1864","0.1546","0.1979","None of the above"],"e"),
   7:(CONCL,"c"),
   8:(["0.2812","0.4175","0.4603","0.4382","0.5753"],"b"),
   9:([q+" quarters" for q in ["1.0724","0.7936","0.8381","1.1875"]]+["None of the above"],"b"),
   10:(CONCL,"a"),
   11:(["3.502","3.962","4.169","2.973","None of the above"],"d"),
   12:(["4.91","0.357","1.52","3.93","0.0624"],"c"),
   13:(["4.1030","-2.9915","3.3687","-5.0190","None of the Above"],"e"),
   14:(["1.5192","1.2722","1.1838","2.3542","None of the Above"],"d"),
   15:(["-3.3043","-4.0227","-4.9462","-1.8864","None of the Above"],"a"),
   16:(["2.1505","2.5901","1.4446","2.0560","None of the Above"],"a"),
   17:(["1.2677","0.8780","0.9265","0.6499","None of the Above"],"b"),
   18:(["0.4956","0.2788","0.3993","0.2478","None of the Above"],"c"),
   19:(["0.5276","0.6897","0.9635","0.7520","None of the Above"],"b"),
  })
V["A"] = dict(
  label="Practice A (self-made)", src="variant",
  sub="age >= 30", x4="male", hc_beta="1",
  fe_terms=["d88","d89","grant","grant_1"], fe_years="from 1987 to 1989",
  sid="PNFIC1", sdesc="real private nonresidential fixed investment", end="2025-12-31", h0="0.75",
  a="3.2", xs=["0.41","0.62","0.30","0.55","0.72","0.48"], th0="1.2",
  X=["0.30","1.10","0.25","0.62","1.45","0.08","0.91","0.40"], l0="0.9", lam0="1.5",
  opts={
   1:(["0.1523","0.1701","0.1988","0.1264","0.1850"],"b"),
   2:(["0.01762","0.02511","0.01395","0.02148","None of the above"],"d"),
   3:(CONCL,"e"),
   4:(["0.07112","0.09305","0.08040","0.06420","None of the above"],"c"),
   5:(["0.2010","0.1766","0.2295","0.1548","0.2402"],"a"),
   6:(["0.1219","0.1583","0.1672","0.1105","None of the above"],"e"),
   7:(CONCL,"b"),
   8:(["0.3952","0.5527","0.4203","0.4816","0.5981"],"d"),
   9:([q+" quarters" for q in ["0.8146","1.1023","0.9487","1.2350"]]+["None of the above"],"c"),
   10:(CONCL,"a"),
   11:(["3.214","3.860","4.402","2.975","None of the above"],"b"),
   12:(["5.91","3.40","7.80","4.60","2.10"],"a"),
   13:(["-3.9849","2.6150","3.9849","5.1207","None of the Above"],"c"),
   14:(["4.8730","5.9109","6.4022","3.7518","None of the Above"],"b"),
   15:(["-6.2033","-4.7150","-5.4419","-3.9826","None of the Above"],"c"),
   16:(["1.2874","1.9033","1.5656","2.1140","None of the Above"],"c"),
   17:(["0.5535","0.4102","0.6920","0.4877","None of the Above"],"a"),
   18:(["0.1184","-0.2451","0.3016","-0.0917","None of the Above"],"a"),
   19:(["0.8124","0.9057","0.7641","0.9530","None of the Above"],"b"),
  })
V["B"] = dict(
  label="Practice B (self-made)", src="variant",
  sub="age <= 50", x4="male", hc_beta="1",
  fe_terms=["d88","d89","grant","grant_1","log(sales)"], fe_years="from 1987 to 1989",
  sid="PRFIC1", sdesc="real private residential fixed investment", end="2025-12-31", h0="0.50",
  a="1.6", xs=["0.22","0.51","0.37","0.44","0.60"], th0="2.0",
  X=["1.20","0.35","0.66","0.15","0.52"], l0="1.6", lam0="1.1",
  opts={
   1:(["0.1783","0.1290","0.1562","0.2011","0.1405"],"c"),
   2:(["0.01806","0.02410","0.01277","0.03052","None of the above"],"a"),
   3:(CONCL,"e"),
   4:(["0.08104","0.06737","0.05319","0.07442","None of the above"],"b"),
   5:(["0.1876","0.2455","0.1603","0.2127","0.2310"],"d"),
   6:(["0.1650","0.1207","0.1538","0.1781","None of the above"],"e"),
   7:(CONCL,"c"),
   8:(["0.4410","0.2975","0.5128","0.2506","0.3632"],"e"),
   9:([q+" quarters" for q in ["0.6845","0.5210","0.9077","0.4432"]]+["None of the above"],"a"),
   10:(CONCL,"a"),
   11:(["0.714","1.052","0.488","1.337","None of the above"],"a"),
   12:(["1.90","4.50","2.40","3.06","0.80"],"d"),
   13:(["-0.8672","1.5340","0.8672","2.2015","None of the Above"],"c"),
   14:(["2.4416","3.7803","3.0621","1.8952","None of the Above"],"c"),
   15:(["-2.2580","-3.0147","-1.6632","-2.7815","None of the Above"],"a"),
   16:(["1.3889","1.7361","2.0833","2.4479","None of the Above"],"b"),
   17:(["0.6211","0.9502","0.7764","0.5435","None of the Above"],"c"),
   18:(["0.6554","0.8193","1.0427","0.4916","None of the Above"],"b"),
   19:(["0.4126","0.5204","0.3358","0.6890","None of the Above"],"a"),
  })
V["C"] = dict(
  label="Practice C (self-made)", src="variant",
  sub=None, x4="fsize", hc_beta="1",
  fe_terms=["d88","d89","grant","grant_1","log(employ)"], fe_years="from 1987 to 1989",
  sid="FPIC1", sdesc="real private fixed investment", end="2019-12-31", h0="1.30",
  a="4.0", xs=["0.70","0.58","0.81","0.66","0.75","0.62","0.79"], th0="1.5",
  X=["0.12","0.95","0.40","1.60","0.22","0.71","0.33","1.05","0.58"], l0="0.7", lam0="0.6",
  opts={
   1:(["0.1602","0.1938","0.1247","0.1753","0.2090"],"d"),
   2:(["0.01688","0.02703","0.02115","0.01294","None of the above"],"c"),
   3:(CONCL,"e"),
   4:(["0.07476","0.06103","0.08912","0.05288","None of the above"],"a"),
   5:(["0.1903","0.2179","0.2461","0.1725","0.2338"],"b"),
   6:(["0.1324","0.1790","0.1558","0.1116","None of the above"],"c"),
   7:(CONCL,"a"),
   8:(["0.5834","0.7746","0.7111","0.6402","0.8195"],"c"),
   9:([q+" quarters" for q in ["1.7402","2.3155","1.5520","2.0326"]]+["None of the above"],"d"),
   10:(CONCL,"a"),
   11:(["2.556","3.107","1.988","2.840","None of the above"],"a"),
   12:(["2.20","4.60","1.40","5.50","3.18"],"e"),
   13:(["2.4649","-2.4649","3.7106","1.3382","None of the Above"],"a"),
   14:(["2.6508","3.1793","4.0217","2.1874","None of the Above"],"b"),
   15:(["-6.1055","-8.4470","-7.3821","-5.2318","None of the Above"],"c"),
   16:(["1.2081","1.8121","1.3591","1.5101","None of the Above"],"d"),
   17:(["0.5034","0.6712","0.4027","0.5879","None of the Above"],"a"),
   18:(["1.4464","2.1696","1.8080","1.2053","None of the Above"],"c"),
   19:(["0.0706","0.1058","0.0423","0.1411","None of the Above"],"a"),
  })

ORDER = ["original","A","B","C"]
LETTERS = "abcde"

def key_str(v):
    return " ".join(f"{q}{v['opts'][q][1]}" for q in range(1,20))

def opts_line(v, q):
    o, c = v["opts"][q]
    return "# " + "   ".join(f"{LETTERS[i]}. {t}" for i, t in enumerate(o))

def r_practice(name, mcq=True):
    v = V[name]
    kind = "multiple choice" if mcq else "free response"
    L = []
    if name == "original":
        L.append(f"# ECON 5021 Final Data Analysis: Original sample ({kind}) - exam 26121000001")
        L.append("# 19 questions. Type each commented code block on the blank lines under it,")
        L.append("# then write the code that answers each question. Key: practice_solutions_original.r")
        L.append("# Transcribed from '~/Downloads/ECON 5021 Final Data Analysis SAMPLE 26121000001.pdf' (iPhone scan,")
        L.append("# received Dec 14, 2026 via AirDrop/sharingd; not posted on Canvas). See README.md for the authenticity check.")
    else:
        L.append(f"# ECON 5021 Final Data Analysis: Practice {name} ({kind})")
        L.append("# 19 questions. Type each commented code block on the blank lines under it,")
        L.append(f"# then write the code that answers each question. Key: practice_solutions_{name}.r")
        L.append("# Self-made variant of the 19-question Final Data Analysis SAMPLE: same question formats and order, different data and answers.")
    L.append("")
    def q(n, lines, blank=4):
        L.extend("# " + s if s else "#" for s in lines)
        if mcq:
            L.append(opts_line(v, n))
        L.extend([""] * blank)
    x4 = v["x4"]
    load1 = ["library(wooldridge)", "dat = wooldridge::k401ksubs"]
    extra = []
    if v["sub"]:
        extra = [f"and keep only the observations with {v['sub']}:"]
        load1.append(f"dat = subset(dat, {v['sub']})")
    q(1, ["1. This is the start of a multipart question. The information below pertains to question 1 to question 4.",
          "The k401ksubs dataset contains observations on individual financial wealth. Load the data",
          "into R using the wooldridge package:"] + extra + [""] + load1 + ["", "", "", "", "", "",
          "Estimate the following OLS regression for the net financial wealth:", "",
          f"    nettfai = β0 + β1 inci + β2 agei + β3 {x4}i + β4 e401ki + ui", "",
          "The dependent variable nettfa measures net financial assets. The variable inc measures",
          "income, age is the individual’s age, " + ("male is an indicator for being male," if x4=="male" else "fsize is the family size,") + " and e401k indicates",
          "eligibility for a 401(k) plan.",
          "What is the R 2 from the OLS regression above?"], blank=3)
    q(2, ["2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What",
          "is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?",
          "Hint: If the original regression omits observations due to missing values, you must remove",
          "those observations before estimating the auxiliary regression. Check whether na.action",
          "appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,",
          "] to remove the omitted observations."])
    q(3, ["3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can",
          "draw using the Breusch-Pagan test?"])
    q(4, ["4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1 (the coefficient on",
          "inc), without any degrees-of-freedom adjustment?"])
    def rterm(t):
        if t.startswith("log("):
            return t[:-1] + "i)"
        return t + "i"
    beta = " + ".join(f"β{i+1} {rterm(t)}" for i, t in enumerate(v["fe_terms"]))
    q(5, ["5. This is the start of a multipart question. The information below pertains to question 5 to question 7.",
          f"The jtrain dataset contains observations on manufacturing firms {v['fe_years']}. Load",
          "the data into R using the wooldridge package:", "",
          "library(wooldridge)", "dat = wooldridge::jtrain", "", "", "", "", "", "",
          "Consider the following regression for the logarithm of the firm’s scrap rate:", "",
          f"log(scrapi) = β0 + {beta} + ui", "",
          "The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The",
          "variable grant indicates whether the firm received a job-training grant in the current year,",
          "while grant_1 indicates whether it received a grant in the previous year.",
          "The variable fcode identifies each firm, which may appear in multiple years. Estimate the",
          "model using firm fixed effects, with standard errors clustered at the firm level.",
          "What is the within-R 2 of the estimated model?"], blank=3)
    q(6, ["6. What is the firm-clustered standard error for the estimated coefficient on grant?"])
    q(7, ["7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest",
          "conclusion we can draw from the hypothesis test?"])
    q(8, ["8. This is the start of a multipart question. The information below pertains to question 8 to question 11.",
          f"The following code retrieves the annualized quarterly percentage growth rate of {v['sdesc']}",
          "in the United States.", "",
          "library(fredr)", f'fredr("{v["sid"]}",',
          '       observation_start = as.Date("2007-01-01"),',
          f'       observation_end = as.Date("{v["end"]}"),',
          '       units = "pca")', "", "", "", "", "", "",
          "Estimate the following AR(1) model using these data:", "",
          "                      yt = α + ρyt−1 + εt", "",
          "What is the OLS estimate of ρ?"], blank=3)
    q(9, ["9. Given the information above.",
          "The half-life of a shock is the number of quarters h required for the effect of the shock to",
          "decrease by half:", "",
          "                                          ρh = 0.5", "",
          "What is the estimated half-life?"])
    q(10, ["10. Given the information above.",
           f"Consider the null hypothesis H0 : h = {v['h0']}, where h is the half-life measured in quarters.",
           "What is the strongest conclusion we can draw from this hypothesis test?"])
    q(11, ["11. Given the information above.",
           "Assuming the AR(1) process is stationary and E(εt) = 0,", "",
           "                          E(yt) = α + ρE(yt−1)", "",
           f"What is the unconditional mean of the annualized quarterly growth rate of {v['sdesc']}?"])
    nobs = len(v["xs"])
    q(12, ["12. This is the start of a multipart question. The information below pertains to question 12 to question 14.",
           "Suppose x is a continuous random variable with probability density function", "",
           f"            f (x|θ) = ({v['a']} × θ) x^({v['a']}−1) (1 − x^{v['a']})^(θ−1)", "",
           f"You observe {NUMW[nobs-1]} independent observations of x:", "",
           "                      " + "    ".join(v["xs"]), "",
           "Using these observations, answer the following question.",
           "Which of the following values of θ produces the largest log-likelihood?"])
    q(13, ["13. Given the information above.",
           f"What is the gradient of the log-likelihood evaluated at θ = {v['th0']}?"])
    q(14, ["14. Given the information above.",
           "What is the maximum likelihood estimate of θ?"])
    nx = len(v["X"])
    q(15, ["15. This is the start of a multipart question. The information below pertains to question 15 to question 19.",
           f"Many workers quit their job after a short period of time. You have data from {nx} workers which",
           "represents the number of years they were employed in their first job that is provided below",
           "           X = ( " + "  ".join(v["X"]) + " )", "",
           "You assume that the years that individual i will be employed in their first job (xi) can be",
           "represented by an exponential distribution with rate parameter λ, such that", "",
           "                                   f (xi|λ) = λe^(−λxi)", "",
           "Given this model,",
           f"What is the value of the log likelihood derived from these {nx} observations if λ = {v['l0']}?"])
    q(16, ["16. Given the information above.", "What is the maximum likelihood estimate of λ?"])
    q(17, ["17. Given the information above.", "What is the standard error of the maximum likelihood estimate of λ?"])
    q(18, ["18. Given the information above.",
           f"Consider the null hypothesis that H0 : λ = {v['lam0']}. Using the maximum likelihood estimates,",
           "what is the value of the z-statistic for this hypothesis test?"])
    q(19, ["19. Given the information above.",
           f"Consider the null hypothesis that H0 : λ = {v['lam0']}. Using the maximum likelihood estimates,",
           "what is the p-value for the two-sided hypothesis test?"], blank=1)
    return "\n".join(L) + "\n"

def r_solution(name):
    v = V[name]
    L = []
    if name == "original":
        L += ["# ECON 5021 Final Data Analysis: Original sample (26121000001) - solution key",
              "# Covers practice_final_mcq_original.r and practice_final_frq_original.r (same questions)."]
    else:
        L += [f"# ECON 5021 Final Data Analysis: Practice {name} (self-made variant) - solution key",
              f"# Covers practice_final_mcq_{name}.r and practice_final_frq_{name}.r (same questions)."]
    L += [f"# MCQ: {key_str(v)}",
          "# The number printed is the answer; the letter in the comment is the MCQ choice.",
          "# Key by the assistant, not the instructor: no official key exists for this sample.",
          "# Needs internet access to FRED (questions 8-11). FRED revisions can move the last digit.",
          "",
          "# Syntax to memorize",
          '#   BP auxiliary regression   u2 = resid(m)^2; lm(u2 ~ <same regressors>);  LM = n * R2_aux ~ chisq(K)',
          '#   HC0 standard error        sqrt(vcovHC(m, type = "HC0")["inc", "inc"])        (sandwich)',
          '#   fixed effects, cluster SE feols(y ~ x | fcode, data = dat, cluster = ~fcode)   (fixest); within R2: r2(fe, "wr2")',
          "#   AR(1)                     n = length(y); lm(y[-1] ~ y[-n])",
          "#   half-life                 log(0.5) / log(rho);  delta-method SE: |dh/drho| * se(rho), dh/drho = -log(0.5)/(rho*log(rho)^2)",
          "#   long-run mean             alpha / (1 - rho)",
          f"#   density loglik            sum(log(a*theta) + (a-1)*log(x) + (theta-1)*log(1 - x^a)),  a = {v['a']}   (theta and a are swapped relative to the Unit 4 sample)",
          "#   density gradient          n/theta + sum(log(1 - x^a))   (or numDeriv::grad(ll, theta))",
          "#   density MLE               -n / sum(log(1 - x^a));   optimize(ll, c(0.01, 50), maximum = TRUE)$maximum",
          "#   exponential loglik        sum(dexp(X, rate = lambda, log = TRUE))  =  n*log(lambda) - lambda*sum(X)",
          "#   exponential MLE           n / sum(X);   SE = lambda_hat / sqrt(n)   (from -H^-1, H = -n/lambda^2)",
          "#   z test and p-value        z = (lambda_hat - lambda_0) / SE;   p = 2*pnorm(-abs(z))",
          "",
          "library(wooldridge)", "library(sandwich)", "library(fixest)", "library(fredr)",
          'fredr_set_key("296957903c04db2287e557c017c3ad45")', "",
          "conclusion = function(p) {",
          '  if (p > 0.10) "a" else if (p > 0.05) "b" else if (p > 0.01) "c" else if (p > 0.001) "d" else "e"',
          "}", ""]
    o = v["opts"]
    c = lambda q: f"   # ({o[q][1]})"
    nota = lambda q: "   # None of the above" if o[q][0][LETTERS.index(o[q][1])].startswith("None") else ""
    x4 = v["x4"]
    L += [f"# ---- Q1-4: k401ksubs{', ' + v['sub'] if v['sub'] else ''}, heteroskedasticity ----",
          "dat = wooldridge::k401ksubs"]
    if v["sub"]:
        L.append(f"dat = subset(dat, {v['sub']})")
    L += [f"m = lm(nettfa ~ inc + age + {x4} + e401k, data = dat)", "",
          "# Q1. R-squared from the OLS regression",
          "round(summary(m)$r.squared, 4)" + c(1), "",
          "# Q2. R-squared of the Breusch-Pagan auxiliary regression (squared residuals on the regressors)",
          "u2 = resid(m)^2",
          "new_data = if (!is.null(m$na.action)) dat[-m$na.action, ] else dat",
          f"aux = lm(u2 ~ inc + age + {x4} + e401k, data = cbind(new_data, u2 = u2))",
          "round(summary(aux)$r.squared, 5)" + c(2), "",
          "# Q3. BP test of homoskedasticity: LM = n * R2_aux, df = number of regressors",
          "LM = nobs(aux) * summary(aux)$r.squared",
          "p_bp = pchisq(LM, df = 4, lower.tail = FALSE)",
          "c(LM = round(LM, 2), p = signif(p_bp, 3), letter = conclusion(p_bp))" + c(3), "",
          "# Q4. HC0 standard error for inc (beta_1; no degrees-of-freedom adjustment)",
          'round(sqrt(vcovHC(m, type = "HC0")["inc", "inc"]), 5)' + nota(4) + c(4), ""]
    ft = " + ".join(v["fe_terms"])
    L += ["# ---- Q5-7: jtrain, firm fixed effects with firm-clustered SE ----",
          "dat = wooldridge::jtrain",
          f"fe = feols(log(scrap) ~ {ft} | fcode, data = dat, cluster = ~fcode)", "",
          "# Q5. Within-R-squared",
          'round(r2(fe, "wr2"), 4)' + c(5), "",
          "# Q6. firm-clustered standard error for grant",
          "ct = coeftable(fe)",
          'round(ct["grant", "Std. Error"], 4)' + nota(6) + c(6), "",
          "# Q7. H0: coefficient on grant = 0 (clustered). fixest uses a t distribution with G - 1 df.",
          'p_g = ct["grant", "Pr(>|t|)"]',
          'c(t = round(ct["grant", "t value"], 2), p = signif(p_g, 3), letter = conclusion(p_g))' + c(7), ""]
    L += [f"# ---- Q8-11: {v['sid']}, AR(1) ----",
          f'y = fredr("{v["sid"]}", observation_start = as.Date("2007-01-01"), observation_end = as.Date("{v["end"]}"), units = "pca")$value',
          "n = length(y)",
          "ar = lm(y[-1] ~ y[-n])",
          'rho = unname(coef(ar)["y[-n]"]); alpha = unname(coef(ar)["(Intercept)"])',
          'se_rho = summary(ar)$coefficients["y[-n]", "Std. Error"]', "",
          "# Q8. OLS estimate of rho",
          "round(rho, 4)" + c(8),
          'paste0("n = ", sum(!is.na(y)), " non-missing observations")', "",
          "# Q9. Half-life: rho^h = 0.5",
          "h = log(0.5) / log(rho)",
          "round(h, 4)" + c(9), "",
          f"# Q10. H0: h = {v['h0']}. h is a nonlinear function of rho, so use the delta method:",
          "#   se(h) = |dh/drho| * se(rho),  dh/drho = -log(0.5) / (rho * log(rho)^2)",
          "se_h = abs(-log(0.5) / (rho * log(rho)^2)) * se_rho",
          f"t_h = (h - {v['h0']}) / se_h",
          "p_h = 2 * pt(-abs(t_h), df = df.residual(ar))",
          "c(t = round(t_h, 2), p = signif(p_h, 3), letter = conclusion(p_h))" + c(10),
          f"#   Alternative: test the equivalent H0: rho = 0.5^(1/{v['h0']}) directly with the t-statistic for rho.",
          f"rho0 = 0.5^(1 / {v['h0']})",
          "t_direct = (rho - rho0) / se_rho",
          "p_direct = 2 * pt(-abs(t_direct), df = df.residual(ar))",
          'c(t = round(t_direct, 2), p = signif(p_direct, 3), conclusion = conclusion(p_direct))   # alternative direct test on rho',
          "#   The key uses the delta method, because the hypothesis is stated about h (same convention as Exam3 Q10).",
          "",
          "# Q11. Unconditional mean alpha / (1 - rho)",
          "round(alpha / (1 - rho), 3)" + c(11), ""]
    xs = ", ".join(v["xs"])
    L += [f"# ---- Q12-14: density f(x|theta) = (a*theta) x^(a-1) (1 - x^a)^(theta-1), a = {v['a']} ----",
          f"x = c({xs})",
          f"a = {v['a']}",
          "ll = function(theta) sum(log(a * theta) + (a - 1) * log(x) + (theta - 1) * log(1 - x^a))",
          "nobs = length(x)", "",
          "# Q12. Log-likelihood at each listed theta; pick the largest"]
    grid = [t for t in o[12][0] if not t.startswith("None")]
    L += [f"grid = c({', '.join(grid)})",
          "round(setNames(sapply(grid, ll), grid), 4)" + c(12), "",
          f"# Q13. Gradient of the log-likelihood at theta = {v['th0']}",
          "g = function(theta) nobs / theta + sum(log(1 - x^a))",
          f"round(g({v['th0']}), 4)" + nota(13) + c(13),
          f"round(numDeriv::grad(ll, {v['th0']}), 4)   # numerical check", "",
          "# Q14. MLE of theta: -n / sum(log(1 - x^a))",
          "round(-nobs / sum(log(1 - x^a)), 4)" + c(14),
          "round(optimize(ll, c(0.01, 50), maximum = TRUE)$maximum, 4)   # numerical check", ""]
    L += ["# ---- Q15-19: exponential, f(x|lambda) = lambda exp(-lambda x) ----",
          f"X = c({', '.join(v['X'])})",
          "nobs = length(X)", "",
          f"# Q15. Log-likelihood at lambda = {v['l0']}",
          f"round(sum(dexp(X, rate = {v['l0']}, log = TRUE)), 4)" + c(15), "",
          "# Q16. MLE of lambda: n / sum(X)",
          "lambda_hat = nobs / sum(X)",
          "round(lambda_hat, 4)" + c(16), "",
          "# Q17. SE of lambda_hat: sqrt(-1/H), H = -n/lambda^2, so SE = lambda_hat / sqrt(n)",
          "se = lambda_hat / sqrt(nobs)",
          "round(se, 4)" + c(17),
          "negll = function(l) -sum(dexp(X, rate = l, log = TRUE))",
          'round(sqrt(1 / optim(1, negll, method = "BFGS", hessian = TRUE)$hessian[1, 1]), 4)   # numerical check from optim Hessian', "",
          f"# Q18. z-statistic for H0: lambda = {v['lam0']}",
          f"z = (lambda_hat - {v['lam0']}) / se",
          "round(z, 4)" + c(18), "",
          "# Q19. Two-sided p-value",
          "round(2 * pnorm(-abs(z)), 4)" + c(19)]
    return "\n".join(L) + "\n"

def tx(s):
    return s.replace("%", r"\%").replace("_", r"\_").replace("&", r"\&")

def opts_tex(v, q):
    o, c = v["opts"][q]
    out = [r"\begin{opts}"]
    for i, t in enumerate(o):
        t2 = tx(t)
        if t2.startswith("-"):
            t2 = f"\\({t2}\\)"
        if LETTERS[i] == c:
            t2 = r"\ca{" + t2 + "}"
        out += ["", r"\item " + t2, ""]
    out.append(r"\end{opts}")
    return "\n".join(out)

def body_tex(name):
    v = V[name]
    x4 = v["x4"]
    P = []
    sub = ""
    load_extra = ""
    if v["sub"]:
        sub = f" and keep only the observations with {tx(v['sub'])}"
        load_extra = "\\\\\n\\texttt{dat = subset(dat, " + tx(v["sub"]) + ")}"
    x4desc = "male is an indicator for being male," if x4 == "male" else "fsize is the family size,"
    P.append(r"""\item \multipart{1}{4}

The k401ksubs dataset contains observations on individual financial wealth. Load the data into R using the wooldridge package""" + sub + r""":\par

\medskip
\texttt{library(wooldridge)}\\
\texttt{dat = wooldridge::k401ksubs}""" + load_extra + r"""
\medskip

Estimate the following OLS regression:
\[nettfai = \beta_{0} + \beta_{1} inci + \beta_{2} agei + \beta_{3} """ + x4 + r"""i + \beta_{4} e401ki + u_i\]

The dependent variable nettfa measures net financial assets. The variable inc measures income, age is the individual's age, """ + x4desc + r""" and e401k indicates eligibility for a 401(k) plan.\\

What is the $R^2$ from the OLS regression above?

""" + opts_tex(v, 1))
    P.append(r"""\item Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What is the $R^2$ from the auxiliary regression used to construct the Breusch-Pagan test statistic?

\par \textit{Hint: If the original regression omits observations due to missing values, you must remove those observations before estimating the auxiliary regression. Check whether na.action appears in names(lm\_output). If it does, use new\_data = old\_data[-lm\_output\$na.action, ] to remove the omitted observations.}

""" + opts_tex(v, 2))
    P.append(r"""\item Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can draw using the Breusch-Pagan test?

""" + opts_tex(v, 3))
    P.append(r"""\item What is the heteroskedasticity-consistent standard error (HC0) for $\hat\beta_1$, without any degrees-of-freedom adjustment?

""" + opts_tex(v, 4))
    def term_tex(t, i):
        b = f"\\beta_{{{i+1}}} "
        if t.startswith("log("):
            inner = t[4:-1]
            return b + f"log({inner}i )"
        return b + t.replace("_", r"\_") + "i "
    beta = "+".join(term_tex(t, i) for i, t in enumerate(v["fe_terms"]))
    P.append(r"""\item \multipart{5}{7}

The jtrain dataset contains observations on manufacturing firms """ + v["fe_years"] + r""". Load the data into R using the wooldridge package:\par

\medskip
\texttt{library(wooldridge)}\\
\texttt{dat = wooldridge::jtrain}
\medskip

Consider the following regression for the logarithm of the firm's scrap rate:
\[log(scrapi) = \beta_{0} +""" + beta + r"""+u_i\]

The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The variable grant indicates whether the firm received a job-training grant in the current year, while grant\_1 indicates whether it received a grant in the previous year. The variable fcode identifies each firm, which may appear in multiple years. Estimate the model using firm fixed effects, with standard errors clustered at the firm level.\\

What is the within-$R^2$ of the estimated model?

""" + opts_tex(v, 5))
    P.append(r"""\item What is the firm-clustered standard error for the estimated coefficient on grant?

""" + opts_tex(v, 6))
    P.append(r"""\item Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest conclusion we can draw from the hypothesis test?

""" + opts_tex(v, 7))
    P.append(r"""\item \multipart{8}{11}

The following code retrieves the annualized quarterly percentage growth rate of """ + v["sdesc"] + r""" in the United States.\par

\begin{lstlisting}
library(fredr)
fredr(""" + '"' + v["sid"] + '"' + r""",
       observation_start = as.Date("2007-01-01"),
       observation_end = as.Date(""" + '"' + v["end"] + '"' + r"""),
       units = "pca")
\end{lstlisting}

Estimate the following AR(1) model using these data:
\[ y_t = \alpha + \rho y_{t-1} + \varepsilon_t \]

What is the OLS estimate of $\rho$?

""" + opts_tex(v, 8))
    P.append(r"""\item Given the information above.\par The half-life of a shock is the number of quarters $h$ required for the effect of the shock to decrease by half:

\[ \rho^h = 0.5 \]

What is the estimated half-life?

""" + opts_tex(v, 9))
    P.append(r"""\item Given the information above.\par Consider the null hypothesis $H_0: h = """ + v["h0"] + r"""$, where $h$ is the half-life measured in quarters. What is the strongest conclusion we can draw from this hypothesis test?

""" + opts_tex(v, 10))
    P.append(r"""\item Given the information above.\par Assuming the AR(1) process is stationary and $E(\varepsilon_t) = 0$,

\[ E(y_t) = \alpha + \rho E(y_{t-1}) \]

What is the unconditional mean of the annualized quarterly growth rate of """ + v["sdesc"] + r"""?

""" + opts_tex(v, 11))
    nobs = len(v["xs"]); a = v["a"]
    P.append(r"""\item \multipart{12}{14}

Suppose $x$ is a continuous random variable with probability density function
\[f(x \mid \theta) = (""" + a + r""" \times \theta)\, x^{(""" + a + r""" - 1)} (1 - x^{""" + a + r"""})^{(\theta - 1)}\]
You observe """ + NUMW[nobs-1] + r""" independent observations of $x$:
\[\big(\, """ + r" \quad ".join(v["xs"]) + r""" \,\big)\]
Using these observations, answer the following question.\\
Which of the following values of $\theta$ produces the largest log-likelihood?

""" + opts_tex(v, 12))
    P.append(r"""\item Given the information above.

What is the gradient of the log-likelihood evaluated at $\theta$ = """ + v["th0"] + r"""?

""" + opts_tex(v, 13))
    P.append(r"""\item Given the information above.

What is the maximum likelihood estimate of $\theta$?

""" + opts_tex(v, 14))
    nx = len(v["X"])
    P.append(r"""\item \multipart{15}{19}

Many workers quit their job after a short period of time. You have data from """ + str(nx) + r""" workers which represents the number of years they were employed in their first job that is provided below
\[X = \big(\, """ + r" \quad ".join(v["X"]) + r""" \,\big)\]
You assume that the years that individual $i$ will be employed in their first job ($x_i$) can be represented by an exponential distribution with rate parameter $\lambda$, such that
\[f(x_i \mid \lambda) = \lambda e^{-\lambda x_i}\]
Given this model,\\
What is the value of the log likelihood derived from these """ + str(nx) + r""" observations if $\lambda = """ + v["l0"] + r"""$?

""" + opts_tex(v, 15))
    P.append(r"""\item Given the information above.

What is the maximum likelihood estimate of $\lambda$?

""" + opts_tex(v, 16))
    P.append(r"""\item Given the information above.

What is the standard error of the maximum likelihood estimate of $\lambda$?

""" + opts_tex(v, 17))
    P.append(r"""\item Given the information above.

Consider the null hypothesis that H0 : $\lambda$ = """ + v["lam0"] + r""". Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?

""" + opts_tex(v, 18))
    P.append(r"""\item Given the information above.

Consider the null hypothesis that H0 : $\lambda$ = """ + v["lam0"] + r""". Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?

""" + opts_tex(v, 19))
    return "\n\n".join(P) + "\n"

TEXNAMES = {"original": ("DA_Original", "original_body", "SAMPLE: 26121000001"),
            "A": ("DA_PracticeA", "practiceA_body", "Practice A (self-made)"),
            "B": ("DA_PracticeB", "practiceB_body", "Practice B (self-made)"),
            "C": ("DA_PracticeC", "practiceC_body", "Practice C (self-made)")}

def main():
    for name in ORDER:
        open(os.path.join(OUT, f"practice_final_mcq_{name}.r"), "w").write(r_practice(name, True))
        open(os.path.join(OUT, f"practice_final_frq_{name}.r"), "w").write(r_practice(name, False))
        open(os.path.join(OUT, f"practice_solutions_{name}.r"), "w").write(r_solution(name))
        base, body, label = TEXNAMES[name]
        open(os.path.join(TEX, body + ".tex"), "w").write(body_tex(name))
        open(os.path.join(TEX, base + ".tex"), "w").write(
            "\\input{examstyle}\n\n\\def\\practicelabel{" + label + "}\n\\begin{document}\n\\begin{enumerate}\n\\input{" + body + "}\n\\end{enumerate}\n\\end{document}\n")
        open(os.path.join(TEX, base + "_Key.tex"), "w").write(
            "\\def\\HIGHLIGHT{1}\n\\input{examstyle}\n\n\\def\\practicelabel{" + label + "}\n\\begin{document}\n\\begin{enumerate}\n\\input{" + body + "}\n\\end{enumerate}\n\\end{document}\n")
        print(name, key_str(V[name]))

if __name__ == "__main__":
    main()

