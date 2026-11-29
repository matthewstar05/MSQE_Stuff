



function sstar = s_tilde_star(y,p)
% accepts vector input
pdfy1 = pdf_y1(y,p);
pdfy = pdf_y(y,p);
pr = p.prob; 
oemga = pr.*pdfy1./pdfy;
kappa = p.kappa;
beta = p.beta;
mus = p.mus;
hmax = p.hmax;
shat = kappa.*y + (1-kappa).*mus;
shatstarstar = kappa.*(y-(1-beta).*hmax)./beta+(1-kappa).*p.mus;

sstar = oemga.*shat + (1-oemga).*shatstarstar;


end