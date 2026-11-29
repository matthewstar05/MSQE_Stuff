


function G = cdf_e(e,p)
% accepts arrays, if NaN returns 0
G = normcdf(e./p.sigmae);
G(isnan(G)) = 0;
end