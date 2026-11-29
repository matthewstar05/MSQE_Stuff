

function G = cdf_y2_cond_s(y2,s,p)
% Matrix-valued conditional CDF G(y2 | s).
% y2: vector (will be forced to column, size Mx1)
% s : vector (will be forced to row,    size 1xN)
% Output G: MxN, row i is y2(i), column j is s(j).
% if nan returns 0
beta = p.beta;
hmin = p.hmin;
hmax = p.hmax;
y2star = p.y2star;
% force shapes: rows = y2 points, cols = s points
Y2 = y2(:);           % Mx1
S  = s(:).';          % 1xN
% broadcast to MxN via implicit expansion 
G = zeros(numel(Y2), numel(S));

% Regions
rows_12 = find((Y2 >= y2star) & (Y2 <= hmax));     % [y2star, hmax]
rows_2  = find((Y2 >  hmin)  & (Y2 <  y2star));    % (hmin, y2star)
rows_oth= find((Y2 <  hmin)  | (Y2 >  hmax));      % outside [hmin, hmax]


% Branch 1: map back through h^{-1} and use e ~ N(0, sigma_e^2)
if any(rows_12(:))
    Z = (Y2(rows_12) - (1 - beta).*hmax) ./ beta - S;
    G(rows_12,:) = cdf_e(Z, p);
end

% Branch 2: mass collapses at hmin (no y2-dependence inside this strip)
if any(rows_2(:))
    Z = hmin - S;
    Zmat = repmat(Z,numel(rows_2), 1);
    G(rows_2,:) = cdf_e(Zmat, p);
end

% Other: direct-channel CDF
if any(rows_oth(:))
    Z = Y2(rows_oth) - S;
    G(rows_oth,:) = cdf_e(Z, p);
end



end