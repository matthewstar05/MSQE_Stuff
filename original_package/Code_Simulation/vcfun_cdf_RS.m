


function VC = vcfun_cdf_RS(stildegrid, sgrid, p)
% Fully vectorized Riemann–Stieltjes VC:
% VC = ∬ output( sigma(~s), s ) dG_{~S|S}(~s|s) dG_S(s)
% where sigma(~s) = invcdf_x( G_{~S}(~s), p ).
%
% stildegrid: ~s grid (column or row)
% sgrid: both ~s grid and s grid  (column or row)

% ensure column vectors internally
stildegrid = stildegrid(:);       % Mx1
sgrid = sgrid(:);                 % Nx1

% preliminaries 
[ycrit,~] = stationary_points_stilde(p);
preim_mat =  preimage(stildegrid,p,ycrit);

% sigma(~s) from unconditional CDF of ~S
Gstilde = cdf_stilde(preim_mat, p);        % Mx1
sigma_vec = invcdf_x(Gstilde, p);      % Mx1
% outer CDF over S: bin masses ΔG_S (Nx1)
Gs  = cdf_s(sgrid, p);
dGs = [Gs(1); diff(Gs)];          % sums ~ 1
% conditional CDF matrix Gcond(~s_i | s_j): MxN
Gcond = cdf_stilde_cond_s(preim_mat, sgrid, p);   % rows: tgrid, cols: sgrid
dGcond = [Gcond(1,:); diff(Gcond, 1, 1)];     % MxN bin masses in ~s for each s_j
% payoff matrix OUT(i,j) = f( sigma(~s_i), s_j )
OUT = output(sigma_vec, sgrid, p);            % MxN (meshgrid broadcast)
% inner RS per column, then outer RS over s
col_vals = sum(OUT .* dGcond, 1);             % 1xN
VC = col_vals * dGs;                          % scalar
VC = real(VC);
end
