





function G = cdf_y_cond_s_psi(y,s,p)
Y = y(:);           % Mx1
S  = s(:).';          % 1xN
p0 = p.p0;
gamma = p.gamma;
psi = p0 + gamma.*s;


G = psi.*cdf_e(Y-S,p)+ (1-psi).*cdf_y2_cond_s(Y,S,p);

end