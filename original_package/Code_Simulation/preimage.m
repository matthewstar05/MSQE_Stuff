

function y_roots = preimage(sval,p, ycrit)
% ALL y such that s_tilde(y,p) == sval
y_roots = NaN(length(sval),5);
y2star = p.y2star;
hmin = p.hmin;
hmax = p.hmax;
kappa = p.kappa;
mus = p.mus;

if numel(ycrit) == 2
    s1 = kappa.*y2star + (1-kappa).*mus;
    s2 = s_tilde_star(y2star, p);
    s3 = s_tilde(ycrit(1), p);
    s4 = s_tilde(ycrit(2), p);
    s5 = s_tilde_star(hmax, p);
    %%% linear
    idx_lin = sval <= s1;
    if any(idx_lin(:))
        y_roots(idx_lin,1) = (sval(idx_lin)-(1-kappa).*mus)./kappa;
    end
    %%% jump
    idx_jump = (sval >= s2) & (sval <= s1);
    if any(idx_jump(:))
        y_roots(idx_jump,2) = y2star;
    end
    %%% increasing 1
    idx_increase1 = (sval >= s2) & (sval <= s3);
    if any(idx_increase1(:))
        sval_seg_n = sval(idx_increase1);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(y2star); fright = f(ycrit(1));
            if fleft==0, yrootsn(i) = y2star; end
            if fright==0, yrootsn(i) = ycrit(1); end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [y2star,ycrit(1)]);
            end
        end
        y_roots(idx_increase1,3) = yrootsn;
    end
    %%% decreasing
    idx_decrease = (sval >= s4) & (sval <= s3);
    if any(idx_decrease(:))
        sval_seg_n = sval(idx_decrease);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(ycrit(1)); fright = f(ycrit(2));
            if fleft==0, yrootsn(i) = ycrit(1); end
            if fright==0, yrootsn(i) = ycrit(2); end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [ycrit(1),ycrit(2)]);
            end
        end
        y_roots(idx_decrease,4) = yrootsn;
    end
    %%% increase2
    idx_increase2 = (sval >= s4) & (sval <= s5);
    if any(idx_increase2(:))
        sval_seg_n = sval(idx_increase2);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(ycrit(2)); fright = f(hmax);
            if fleft==0, yrootsn(i) = ycrit(2); end
            if fright==0, yrootsn(i) = hmax; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [ycrit(2),hmax]);
            end
        end
        y_roots(idx_increase2,5) = yrootsn;
    end
    %%% linear 2
    idx_lin2 = sval > s5;
    if any(idx_lin2(:))
        y_roots(idx_lin2,5) = (sval(idx_lin2)-(1-kappa).*mus)./kappa;
    end
elseif isempty(ycrit)
    s1 = kappa.*y2star + (1-kappa).*mus;
    s2 = s_tilde_star(y2star, p);
    s5 = kappa.*hmax + (1-kappa).*mus;
    %%% linear
    idx_lin = sval <= s1;
    if any(idx_lin(:))
        y_roots(idx_lin,1) = (sval(idx_lin)-(1-kappa).*mus)./kappa;
    end
    %%% jump
    idx_jump = (sval > s2) & (sval <= s1);
    if any(idx_jump(:))
        y_roots(idx_jump,2) = y2star;
    end
    %%% increasing 1
    idx_increase1 = (sval > s2) & (sval <= s5);
    if any(idx_increase1(:))
        sval_seg_n = sval(idx_increase1);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
       
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(y2star); fright = f(hmax);
            if fleft==0, yrootsn(i) = y2star; end
            if fright==0, yrootsn(i) = hmax; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [y2star,hmax]);
            end
        end
        y_roots(idx_increase1,5) = yrootsn;
    end
    %%% linear 2
    idx_lin2 = sval > s5;
    if any(idx_lin2(:))
        y_roots(idx_lin2,5) = (sval(idx_lin2)-(1-kappa).*mus)./kappa;
    end
elseif numel(ycrit) == 1
    s1 = kappa.*y2star + (1-kappa).*mus;
    s2 = s_tilde_star(y2star, p);
    s3 = s_tilde(ycrit, p);
    s5 = kappa.*hmax + (1-kappa).*mus;
    %%% linear
    idx_lin = sval <= s1;
    if any(idx_lin(:))
        y_roots(idx_lin,1) = (sval(idx_lin)-(1-kappa).*mus)./kappa;
    end
    %%% jump
    idx_jump = (sval > s2) & (sval <= s1);
    if any(idx_jump(:))
        y_roots(idx_jump,2) = y2star;
    end
    %%% decreasing
    idx_decrease = (sval > s3) & (sval <= s2);
    if any(idx_decrease(:))
        sval_seg_n = sval(idx_decrease);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(y2star); fright = f(ycrit);
            if fleft==0, yrootsn(i) = y2star; end
            if fright==0, yrootsn(i) = ycrit; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [y2star,ycrit]);
            end
        end
        y_roots(idx_decrease,2) = yrootsn;
    end
    %%% increase2
    idx_increase2 = (sval > s3) & (sval <= s5);
    if any(idx_increase2(:))
        sval_seg_n = sval(idx_increase2);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_star(y,p) - sval_seg_n(i);
            fleft = f(ycrit); fright = f(hmax);
            if fleft==0, yrootsn(i) = ycrit; end
            if fright==0, yrootsn(i) = hmax; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [ycrit,hmax]);
            end
        end
        y_roots(idx_increase2,5) = yrootsn;
    end
    idx_lin2 = sval > s5;
    if any(idx_lin2(:))
        y_roots(idx_lin2,5) = (sval(idx_lin2)-(1-kappa).*mus)./kappa;
    end
   
end


