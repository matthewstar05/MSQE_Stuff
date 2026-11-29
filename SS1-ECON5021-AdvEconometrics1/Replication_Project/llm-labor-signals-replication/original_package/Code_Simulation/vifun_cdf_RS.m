







function VI = vifun_cdf_RS(shatgrid,sgrid, p)
% Fully vectorized Riemann–Stieltjes VC:
% VC = ∬ output( sigma(^s), s ) dG_{^S|S}(^s|s) dG_S(s)
% where sigma(^s) = invcdf_x( G_{^S}(^s), p ).
%
% stildegrid: ^s grid (column or row)
% sgrid: s grid  (column or row)

% ensure column vectors internally
shatgrid = shatgrid(:);           % Mx1
sgrid = sgrid(:);                 % Nx1

% --- 0) sigma(^s) from unconditional CDF of ^S
Gshat = cdf_shat(shatgrid, p);        % Mx1
sigma_vec = invcdf_x(Gshat, p);      % Mx1

% --- 1) outer CDF over S: bin masses ΔG_S (Nx1)
Gs  = cdf_s(sgrid, p);
dGs = [Gs(1); diff(Gs)];          % sums ~ 1

% --- 2) conditional CDF matrix Gcond(^s_i | s_j): MxN
Gcond = cdf_shat_cond_s(shatgrid, sgrid, p);   % rows: tgrid, cols: sgrid
dGcond = [Gcond(1,:); diff(Gcond, 1, 1)];     % MxN bin masses in ~s for each s_j

% --- 3) payoff matrix OUT(i,j) = f( sigma(~s_i), s_j )
OUT = output(sigma_vec, sgrid, p);            % MxN (meshgrid broadcast)

% --- 4) inner RS per column, then outer RS over s
col_vals = sum(OUT .* dGcond, 1);             % 1xN
VI = col_vals * dGs;                          % scalar
VI = real(VI);
end
