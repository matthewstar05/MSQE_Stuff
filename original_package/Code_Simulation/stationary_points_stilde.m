


function [ycrit, scrit] = stationary_points_stilde(p)
% Return all interior stationary points of s_tilde_star(y,p) on [y2*, hmax]
y2 = p.y2star; 
hmax = p.hmax;


H = @(y) dstildestar_dy(y,p);
% coarse scan to bracket zeros
M = 1000;                               % can raise to 4000 if needed
ys = linspace(y2, hmax, M).';
Hv = dstildestar_dy(ys,p);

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
scrit = s_tilde_star(ycrit,p);
end

