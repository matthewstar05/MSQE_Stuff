







function Gs = cdf_stilde_psi(preim,p)
% accepts vectors 
cdf1 = cdf_y(preim(:,1),p);
cdf2 = cdf_y(preim(:,2),p);
cdf3 = cdf_y(preim(:,3),p);
cdf4 = cdf_y(preim(:,4),p);
cdf5 = cdf_y(preim(:,5),p);
Gs = cdf5 - cdf4 + cdf3 - cdf2 + cdf1;
Gs = real(Gs);
end
