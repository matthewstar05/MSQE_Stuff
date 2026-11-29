




function dstilde = dstildepsi_dy(y,p)
% derivative of s_tilde(y) w.r.t y in the compressed region [y2star, hmax]
sigmae = p.sigmae;
sigmas = p.sigmas;
mus    = p.mus;
beta   = p.beta;
hmin   = p.hmin;
hmax   = p.hmax;
p0     = p.p0;
gamma  = p.gamma;
y2star = p.y2star;

% constants
Sigma = sigmas^2 + sigmae^2;
kappa = (sigmas^2) / Sigma;
V     = Sigma * kappa * (1 - kappa);

% compressed-argument
zc  = (y - (1 - beta) * hmax) / beta;

% direct-argument quantities
My  = mus + kappa * (y - mus);
Cy  = exp( - (y - mus).^2 ./ (2 * Sigma) ) ./ sqrt(2 * pi * Sigma);

% compressed-argument quantities
Mzc = mus + kappa * (zc - mus);
Czc = exp( - (zc - mus).^2 ./ (2 * Sigma) ) ./ sqrt(2 * pi * Sigma);

% N and D (as in your formula)
D = p0 .* Cy + gamma .* Cy .* My + ( (1 - p0) .* Czc - gamma .* Czc .* Mzc ) ./ beta;
N = p0 .* Cy .* My + gamma .* Cy .* (My.^2 + V) + ( (1 - p0) .* Czc .* Mzc - gamma .* Czc .* (Mzc.^2 + V) ) ./ beta;

% derivatives of Cy and Czc (Czc' is derivative wrt y)
dCy  = -(y - mus) .* Cy ./ Sigma;
dCzc = -(zc - mus) .* Czc ./ (Sigma * beta);   % = d/dy C(zc(y))

% --- derivative D'(y) (corrected) ---
% term1: Cy'*(p0 + gamma My)
% term2: gamma * kappa * Cy
% term3: (1/beta) * Czc' * (1-p0 - gamma*Mzc)  --> implemented as dCzc / beta * (...)
% term4: - gamma * kappa * Czc / (beta^2)
dD = dCy .* (p0 + gamma .* My) + gamma .* kappa .* Cy ...
     + (dCzc ./ beta) .* (1 - p0 - gamma .* Mzc) ...
     - (gamma .* kappa ./ (beta.^2)) .* Czc;

% --- derivative N'(y) (corrected) ---
% term1: dCy*(p0*M + gamma*(M^2+V))
% term2: kappa*Cy*(p0 + 2*gamma*M)
% term3: (1/beta) * dCzc * ((1-p0)*Mzc - gamma*(Mzc^2+V))   -> dCzc/beta * (...)
% term4: + kappa/(beta^2) * Czc * (1-p0 - 2*gamma*Mzc)
dN = dCy .* (p0 .* My + gamma .* (My.^2 + V)) ...
     + kappa .* Cy .* (p0 + 2 .* gamma .* My) ...
     + (dCzc ./ beta) .* ((1 - p0) .* Mzc - gamma .* (Mzc.^2 + V)) ...
     + (kappa ./ (beta.^2)) .* Czc .* ( (1 - p0) - 2 .* gamma .* Mzc );

% final derivative
dstilde = (dN .* D - N .* dD) ./ (D.^2 + eps);

end
