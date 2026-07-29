
% set limits of reaction space 
Limits.lb = [0.04 70 5]; % lower bound [eq_min, T_min, RT_min]
Limits.ub = [0.09 110 20]; % upper bound[eq_max, T_max, RT_max]
Limits.dx = [0.005 2 1]; % rounding bound = [eq_err, T_err, RT_err]
novar =  3; %number of variable

NumberExperiments = 15 ; % 10 experiments for training 
LHS = lhsdesign(NumberExperiments,novar); %perform an LHS experiment where NumberExperiments and NumberObjects are defined from the GUI
%Rounds conditions to nearest dx
Conditions = [];
for i=1:numel(Limits.lb)
Conditions(:,i) = LHS(:,i).*(Limits.ub(:,i)-Limits.lb(:,i))+Limits.lb(:,i); %find the conditions from multiplying all rows from colums 1:number of variables
Conditions(:,i) = round(Conditions(:,i)./Limits.dx(:,i))*Limits.dx(:,i); %rounds the conditions to the nearest integer value
end

%% Run experiments iteratively 
%% get data from analysis or model, form objective function 
% objective 1 and 2 is output data from analysis or model as a matrix
% i.e. 
load('objectives.mat')
Objective1 = Objectives(:,2)
Objective2 = Objectives(:,1)
ObjectiveFunctions = [-Objective1 Objective2]
opt = TSEMO_options;                      
opt.NoOfBachSequential =  1; %number of predicted values
[NewConditions] = TSEMO_V2_SOFR(Conditions,ObjectiveFunctions, Limits.lb,Limits.ub, opt);%feed objective function into algorithm

 for i= 1:numel(Limits.lb)
    NewConditions(:,i) = round(NewConditions(:,i)./Limits.dx(:,i))*Limits.dx(:,i);
 end