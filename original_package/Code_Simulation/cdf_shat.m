

function G = cdf_shat(shat,p)
% accepts vectors 
sig = p.sigmas.^2./sqrt(p.sigmae.^2+p.sigmas.^2);
G = normcdf((shat-p.mus)./sig);
end