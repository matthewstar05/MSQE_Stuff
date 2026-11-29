


function G = cdf_shat_cond_s(shat,s,p)
% accepts vectors and returns matrix (rows for stilde), if NaN returns 0
% force shapes: rows = y2 points, cols = s points
Shat = shat(:);           % Mx1
S  = s(:).';          % 1xN
mu = (1-p.kappa).*p.mus + p.kappa.*S;
sig = p.kappa.*p.sigmae;
G = normcdf((Shat-mu)./sig);
G(isnan(G)) = 0;
G = real(G);
end