

function G = cdf_y_cond_s(y,s,p)
% Matrix-valued conditional CDF G(y | s).
% y: vector (will be forced to column, size Mx1)
% s : vector (will be forced to row,    size 1xN)
% Output G: MxN, row i is y(i), column j is s(j).
% if nan returns 0
prob = p.prob;

% force shapes: rows = y2 points, cols = s points
Y = y(:);           % Mx1
S  = s(:).';          % 1xN

G = prob.*cdf_e(Y-S,p)+ (1-prob).*cdf_y2_cond_s(Y,S,p);

end