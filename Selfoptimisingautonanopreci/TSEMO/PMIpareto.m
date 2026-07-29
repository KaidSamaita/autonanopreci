function [PMI] = PMIpareto(yield,conditions,concSM,RMF)

% RMF = rectant mass flows of each pump (Kg/mL)
% concSM = concentration of SM reservoir

MF1=RMF(1); MF2=RMF(2); MF3=RMF(3); 

Fv1 = conditions(:,1); % get flow rate pump 1
Fv2 = conditions(:,2).*conditions(:,1); % get flow rate pump 2
Fv3 = conditions(:,3).*conditions(:,1); % get flow rate pump 3

Fgr = (Fv1.*MF1)+(Fv2.*MF2)+(Fv3.*MF3); % combined reactant mass flow (Kg/min)

Fgp = (((Fv1.*concSM)./1000).*yield.*211.31)./1000; % product mass flow (Kg/min), 211.31 = product MW 

PMI = Fgr./Fgp; % calculate PMI
