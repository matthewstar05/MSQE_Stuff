

function G = cdf_y(y,p)
% accepts vectors, if NaN returns 0
prob = p.prob;
G = prob.*cdf_y1(y,p)+ (1-prob).*cdf_y2(y,p);
end