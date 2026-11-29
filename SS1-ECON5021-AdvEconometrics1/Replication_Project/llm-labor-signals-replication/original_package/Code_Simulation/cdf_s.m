

function G = cdf_s(s,p)
% accepts arrays, if NaN returns 0
G = normcdf((s-p.mus)./p.sigmas);
G(isnan(G)) = 0;
end