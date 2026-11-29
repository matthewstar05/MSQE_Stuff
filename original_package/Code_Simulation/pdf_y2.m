

function g = pdf_y2(y2,p)
% accepts vectors, if NaN returns 0
beta = p.beta;
hmin = p.hmin;
hmax = p.hmax;
y2star = beta.*hmin + (1-beta).*hmax; % cutoff


g = zeros(size(y2));
idx_y2star_to_hmax = (y2>=y2star) & (y2<=hmax);
idx_hmin_to_y2star = (y2>hmin) & (y2<y2star);
idx_other = (y2 > hmax) | (y2 < hmin);

g(idx_y2star_to_hmax) = pdf_y1((y2(idx_y2star_to_hmax)-(1-beta).*hmax)./beta,p)./beta;
g(idx_hmin_to_y2star) = zeros(sum(idx_hmin_to_y2star),1);
g(idx_other) = pdf_y1(y2(idx_other),p);


end