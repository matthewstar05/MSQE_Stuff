


function est = s_tilde_psi(y,p)
sigmae = p.sigmae;
sigmas = p.sigmas;
mus = p.mus;
beta = p.beta;
hmin = p.hmin;
hmax = p.hmax;
p0 = p.p0;
gamma = p.gamma;
y2star = p.y2star;
Sigma = sigmas^2+sigmae^2; 
kappa = p.kappa; 
V = Sigma.*kappa.*(1-kappa);


est = zeros(size(y));
%%% lower
idx_lower = (y <= hmin) | (y > hmax);
if any(idx_lower(:))
    My = mus + kappa.*(y(idx_lower) - mus);
    est(idx_lower) = My;
end

%%% middle 
idx_middle = (y>hmin) & (y<=y2star);
if any(idx_middle(:))
    My = mus + kappa.*(y(idx_middle) - mus);
    S = p0 + gamma.*My;
    T = p0.*My + gamma.*(My.^2+V);
    est(idx_middle) = T./S;
end

%%% upper 
idx_upper = (y>y2star) & (y<=hmax);
if any(idx_upper(:))
    zc = (y(idx_upper) - (1-beta).*hmax)./beta;
    My = mus + kappa.*(y(idx_upper) - mus);
    Cy = exp(-(y(idx_upper)-mus).^2./(2.*Sigma))./sqrt(2.*pi.*Sigma);
    Mzc = mus + kappa.*(zc - mus);
    Czc = exp(-(zc-mus).^2./(2.*Sigma))./sqrt(2.*pi.*Sigma);
    D = p0.*Cy + gamma.*Cy.*My + ((1-p0).*Czc-gamma.*Czc.*Mzc)./beta;
    N = p0.*Cy.*My + gamma.*Cy.*(My.^2+V) + ((1-p0).*Czc.*Mzc-gamma.*Czc.*(Mzc.^2+V))./beta;
    est(idx_upper) = N./D;
end


end