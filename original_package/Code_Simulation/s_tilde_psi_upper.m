







function est = s_tilde_psi_upper(y,p)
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
zc = (y - (1-beta).*hmax)./beta;
My = mus + kappa.*(y - mus);
Cy = exp(-(y-mus).^2./(2.*Sigma))./sqrt(2.*pi.*Sigma);
Mzc = mus + kappa.*(zc - mus);
Czc = exp(-(zc-mus).^2./(2.*Sigma))./sqrt(2.*pi.*Sigma);
D = p0.*Cy + gamma.*Cy.*My + ((1-p0).*Czc-gamma.*Czc.*Mzc)./beta;
N = p0.*Cy.*My + gamma.*Cy.*(My.^2+V) + ((1-p0).*Czc.*Mzc-gamma.*Czc.*(Mzc.^2+V))./beta;
est = N./D;
end