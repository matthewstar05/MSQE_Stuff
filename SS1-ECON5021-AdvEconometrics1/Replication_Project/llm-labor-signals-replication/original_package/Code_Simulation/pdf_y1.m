

function g = pdf_y1(y,p)
% accepts vectors, if NaN returns 0
mus =p.mus;
sigmas = p.sigmas;
sigmae = p.sigmae;

meany1 = mus;
stddevy1 = sqrt(sigmae.^2+sigmas.^2);
g = normpdf((y-meany1)./stddevy1)./stddevy1;
g(isnan(g)) = 0;



end