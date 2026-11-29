




function Gs = cdf_stilde_cond_s_psi(preim,s,p)
% Matrix-valued conditional CDF G(stilde | s).
% preim: vector as created by preim-function
% s : vector (will be forced to row,    size 1xN)
% Output G: MxN, row i is y(i), column j is s(j).
cdf1 = cdf_y_cond_s_psi(preim(:,1),s, p);
cdf2 = cdf_y_cond_s_psi(preim(:,2),s, p);
cdf3 = cdf_y_cond_s_psi(preim(:,3),s, p);
cdf4 = cdf_y_cond_s_psi(preim(:,4),s, p);
cdf5 = cdf_y_cond_s_psi(preim(:,5),s, p);
Gs = cdf5 - cdf4 + cdf3 - cdf2 + cdf1;
Gs = real(Gs);
end