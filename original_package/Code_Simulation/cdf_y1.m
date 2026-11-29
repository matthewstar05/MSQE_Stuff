

function G = cdf_y1(y,p)
% accepts vectors, if NaN returns 0
mus =p.mus;
sigmas = p.sigmas;
sigmae = p.sigmae;

meany1 = mus;
stddevy1 = sqrt(sigmae.^2+sigmas.^2);
G = normcdf((y-meany1)./stddevy1);
G(isnan(G)) = 0;


end