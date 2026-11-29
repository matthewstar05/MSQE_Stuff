






function est = s_tilde_psi_middle(y,p)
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
My = mus + kappa.*(y - mus);
S = p0 + gamma.*My;
T = p0.*My + gamma.*(My.^2+V);
est = T./S;
end