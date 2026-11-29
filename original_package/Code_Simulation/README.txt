================================================================================
  README — Model Replication Code
  Replication Package for:
  "Labor Market Signals: The Role of Large Language Models"
  Abbas Nejad, Musillo, Wicker, and Zaccaria
================================================================================

OVERVIEW
--------
This folder contains the Matlab scripts and functions used for:
  (1) Calibrating the model (Table 5)
  (2) Computing the sensitivity of misallocation to parameter `p` (Figure 4)
  (3) Computing sensitivity of output to correlation between LLM use and skill (Figure A16)
  (4) Producing Figures 4 and A16




EXECUTION ORDER
---------------
The script can be run by running main.m. All other matlab codes are helper functions called by main.m. 
In main.m, the folder directory needs to be changed in line 7 to your directory.



SCRIPT DESCRIPTIONS
-------------------
cdf_e.m
  Description:   CDF of signal error, Gaussian with mean 0 
cdf_s.m
  Description:   CDF of skill, Gaussian
cdf_shat.m
  Description:   CDF of \hat{s} (estimate of skill given no LLM usage), Gaussian
cdf_shat_cond_s.m
  Description:   CDF of \hat{s}|s (estimate of skill given no LLM usage, conditional on true skill s), Gaussian
cdf_stilde.m
  Description:   CDF of \tilde{s} (estimate of skill) used for Figure 4. Since tilde{s} function is non-linear, to calculate the CDF, the pre-image of tilde{s} is required
cdf_stilde_cond_s.m
  Description:   CDF of \tilde{s} conditional on skill s, used for Figure 4
cdf_stilde_cond_s_psi.m
  Description:   CDF of \tilde{s} conditional on skill s, used for Figure A16
cdf_stilde_psi.m
  Description:   CDF of \tilde{s} (estimate of skill) used for Figure A16. Since tilde{s} function is non-linear, to calculate the CDF, the pre-image of tilde{s} is required
cdf_y_cond_s_psi.m
  Description:   CDF of y (signal) conditional on skill s, used for Figure A16
cdf_y_cond_s.m
  Description:   CDF of y (signal) conditional on skill s, used for Figure 4
cdf_y.m
  Description:   CDF of y (signal)
cdf_y1.m
  Description:   CDF of y1 (signal without LLM) 
cdf_y2_cond_s.m
  Description:   CDF of y2 (signal with LLM) conditional on skill s
cdf_y2.m
  Description:   CDF of y2 (signal with LLM)
dstildepsi_dy.m
  Description:   Derivative of tilde{s}(y) w.r.t. signal y, used for Figure A16
dstildestar_dy.m
  Description:   Derivative of the non-linear part of tilde{s}(y), used for Figure 4
invcdf_x.m
  Description:   Inverse CDF of firm productivity, x
output.m
  Description:   Output function f(.,.)
pdf_y.m
 Description:    PDF of signal y
pdf_y1.m
  Description:   PDF of y1 (signal without LLM)
pdf_y2.m
  Description:   PDF of y2 (signal with LLM)
preimage_psi.m
  Description:   Calculate presage of \tilde{s}(y) in order to calculate the CDF of \tilde{s}. Used for Figure A16
preimage.m
  Description:   Calculate presage of \tilde{s}(y) in order to calculate the CDF of \tilde{s}. Used for Figure 4
s_tilde_psi_middle.m and s_tilde_psi_upper.m
  Description:   \tilde{s} function has three monotonic parts, which can help with determining its pre-image at different parts of its image set. The first part is linear. These two functions provide the other two  sections
s_tilde_psi.m
  Description:   \tilde{s} function, used for Figure A16
s_tilde_star.m and s_tilde.m
  Description:   \tilde{s} functions, used for Figure 4
stationary_points_stilde_psi.m
  Description:   Calculate stationary points of tilde{s} function in order to determine monotonic segments. Used for Figure A16
stationary_points_stilde.m
  Description:   Calculate stationary points of tilde{s} function in order to determine monotonic segments. Used for Figure 4
vcfun_cdf_RS_psi.m
  Description:   Calculate complete-information total value, used for Figure A16
vcfun_cdf_RS.m
  Description:   Calculate complete-information total value
vifun_cdf_RS.m
  Description:   Calculate incomplete-information total value

================================================================================
