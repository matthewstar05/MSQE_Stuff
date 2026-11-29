


function G = cdf_y2(y2,p)
% accepts vectors, if NaN returns 0
beta = p.beta;
hmin = p.hmin;
hmax = p.hmax;
y2star = beta.*hmin + (1-beta).*hmax; % cutoff


G = zeros(size(y2));
idx_y2star_to_hmax = (y2>=y2star) & (y2<=hmax);
if any(idx_y2star_to_hmax(:))
    G(idx_y2star_to_hmax) = cdf_y1((y2(idx_y2star_to_hmax)-(1-beta).*hmax)./beta,p);
end
idx_hmin_to_y2star = (y2>hmin) & (y2<y2star);
if any(idx_hmin_to_y2star(:))
    G(idx_hmin_to_y2star) = cdf_y1(hmin,p);
end
idx_other = (y2 > hmax) | (y2 < hmin);
if any(idx_other(:))
    G(idx_other) = cdf_y1(y2(idx_other),p);
end
G(isnan(G)) = 0;


end