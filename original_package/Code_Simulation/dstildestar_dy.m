



function ds = dstildestar_dy(y,p)
% y can be vector 
%shat = s_hat(y,p);
pr = p.prob; 
muy1 = p.mus;
beta = p.beta;
hmin = p.hmin;
hmax = p.hmax;
sigmay1 = sqrt(p.sigmae.^2+p.sigmas.^2);
kappa = p.kappa;


A = sqrt(1./beta.^2-1)./sigmay1;
B = (muy1-((1-beta).*hmax./beta+muy1)./beta)./(sigmay1.*sqrt(1./beta.^2-1));
K = exp(B.^2/2- (((1-beta).*hmax./beta+muy1).^2-muy1.^2)/(2.*sigmay1.^2));
R = sqrt(2.*pi).*K.*normpdf(A.*y+B);
omegastar = 1./(1+(1-pr).*R./(beta.*pr));
domega = omegastar.*(1-omegastar).*A.*(A.*y+B);



ds = (1-beta).*kappa./beta.*((hmax-y).*domega-omegastar)+kappa./beta;

end