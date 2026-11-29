




function [ycrit, scrit] = stationary_points_stilde_psi(p)
% Return all interior stationary points of s_tilde_star(y,p) on [y2*, hmax]
y2star = p.y2star; 
hmax = p.hmax;


H = @(y) dstildepsi_dy(y,p);
% coarse scan to bracket zeros
M = 2000;                               % can raise to 4000 if needed
ys = linspace(y2star, hmax, M).';
Hv = zeros(M,1);
for i = 1:M 
    Hv(i) = dstildepsi_dy(ys(i),p);
end


% find sign changes
idx = find(sign(Hv(1:end-1)).*sign(Hv(2:end)) < 0);

ycrit = [];
for k = 1:numel(idx)
    a = ys(idx(k)); 
    b = ys(idx(k)+1);
    try
        r = fzero(H, [a,b]);
        ycrit(end+1,1) = r; %#ok<AGROW>
    catch
        % fallback: refine the bracket (bisect once)
        mid = 0.5*(a+b);
        try, r = fzero(H, [a, mid]); ycrit(end+1,1)=r; continue; end
        try, r = fzero(H, [mid, b]); ycrit(end+1,1)=r; continue; end
    end
end

% de-duplicate and sort
if ~isempty(ycrit)
    ycrit = unique(round(ycrit,12));    % kill near-duplicates
    ycrit = ycrit(:);
end
scrit = s_tilde_psi(ycrit,p);
end

