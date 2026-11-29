


function g = pdf_y(y,p)
% accepts vectors 

prob = p.prob;

%g = prob.*pdf_y1(y,p)+ (1-prob).*pdf_y1(hfun(y,p,'hinv'),p)./hfun(hfun(y,p,'hinv'),p,'dh');


g = prob.*pdf_y1(y,p)+ (1-prob).*pdf_y2(y,p);

end