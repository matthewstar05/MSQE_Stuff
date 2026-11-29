

function f = output(x,s,p)
% Matrix-valued CES aggregator on the meshgrid of x and s.
% x: vector (will be forced to row, size 1×N)
% s: vector (will be forced to col, size M×1)
% f: M×N matrix, f(i,j) = (a*x_j^r + (1-a)*s_i^r)^(1/r)

a = p.alpha;
r = p.rho;

X = x(:).';   % row vector
S = s(:);     % col vector

f = (a .* X.^r + (1-a) .* S.^r) .^ (1./r);
end