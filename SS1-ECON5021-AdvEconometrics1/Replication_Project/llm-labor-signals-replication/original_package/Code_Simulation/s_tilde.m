


function est = s_tilde(y,p)
% Vectorized version: works for scalar or array input y
% Returns array est of same size as y
% preallocate output
est = zeros(size(y));
% logical masks for the two branches
mask_nonlin = (y >= p.y2star) & (y <= p.hmax);
mask_lin    = ~mask_nonlin;
% nonlinear branch
if any(mask_nonlin(:))
    est(mask_nonlin) = s_tilde_star(y(mask_nonlin), p);
end
% linear branch
if any(mask_lin(:))
    est(mask_lin) = p.kappa .* y(mask_lin) + (1-p.kappa) .* p.mus;
end
end