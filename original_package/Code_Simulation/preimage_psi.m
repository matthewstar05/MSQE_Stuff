





function y_roots = preimage_psi(sval,p, ycrit)
% ALL y such that s_tilde(y,p) == sval
y_roots = NaN(length(sval),5);
y2star = p.y2star;
hmin = p.hmin;
hmax = p.hmax;
kappa = p.kappa;
mus = p.mus;

if numel(ycrit) == 2
    s1 = s_tilde_psi_middle(y2star,p);
    s2 = s_tilde_psi_upper(y2star,p);
    s3 = s_tilde_psi_upper(ycrit(1),p);
    s4 = s_tilde_psi_upper(ycrit(2),p);
    s5 = s_tilde_psi_upper(hmax, p);
    %%% increasing 1
    idx_increase1 = (sval < s1);
    if any(idx_increase1(:))
        sval_seg_n = sval(idx_increase1);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_psi(y,p) - sval_seg_n(i);
            fleft = f(hmin); fright = f(y2star);
            if fleft==0, yrootsn(i) = hmin; end
            if fright==0, yrootsn(i) = y2star; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [hmin,y2star]);
            end
        end
        y_roots(idx_increase1,1) = yrootsn;
    end
    %%% jump
    idx_jump = (sval >= s2) & (sval <= s1);
    if any(idx_jump(:))
        y_roots(idx_jump,2) = y2star;
    end
    %%% increasing 2
    idx_increase2 = (sval >= s2) & (sval <= s3);
    if any(idx_increase2(:))
        sval_seg_n = sval(idx_increase2);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_psi_upper(y,p) - sval_seg_n(i);
            fleft = f(y2star); fright = f(ycrit(1));
            if fleft==0, yrootsn(i) = y2star; end
            if fright==0, yrootsn(i) = ycrit(1); end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [y2star,ycrit(1)]);
            end
        end
        y_roots(idx_increase2,3) = yrootsn;
    end
    %%% decreasing
    idx_decrease = (sval >= s4) & (sval <= s3);
    if any(idx_decrease(:))
        sval_seg_n = sval(idx_decrease);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_psi_upper(y,p) - sval_seg_n(i);
            fleft = f(ycrit(1)); fright = f(ycrit(2));
            if fleft==0, yrootsn(i) = ycrit(1); end
            if fright==0, yrootsn(i) = ycrit(2); end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [ycrit(1),ycrit(2)]);
            end
        end
        y_roots(idx_decrease,4) = yrootsn;
    end
    %%% increase3
    idx_increase3 = (sval >= s4);
    if any(idx_increase3(:))
        sval_seg_n = sval(idx_increase3);
        yrootsn = NaN(length(sval_seg_n),1);
        for i = 1:length(sval_seg_n) % loop over all svals in this segment
            f = @(y) s_tilde_psi_upper(y,p) - sval_seg_n(i);
            fleft = f(ycrit(2)); fright = f(hmax+0.1);
            if fleft==0, yrootsn(i) = ycrit(2); end
            if fright==0, yrootsn(i) = hmax+0.1; end
            if sign(fleft)*sign(fright) < 0
                yrootsn(i) = fzero(f, [ycrit(2),hmax+0.1]);
            end
        end
        y_roots(idx_increase3,5) = yrootsn;
    end



end


