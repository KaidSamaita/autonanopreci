function output= STYpareto(yield,tR,conc,MW)

% calculates STY. 
% tR = residence time. 
% conc = concentration of SM in reactor.
% MW = molecular weight of product.

STY = (yield.*conc.*MW)./tR; %g/Lmin
output=STY;