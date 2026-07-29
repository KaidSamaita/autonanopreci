
scatter(alldata(:,4),alldata(:,5))
%plot(alldata(:,end))
%[opt, pop] = ndsort(alldata(:,5));
totexps = 30;
z=alldata(:,4);
c=alldata(:,5);
w=alldata(:,1);
x=alldata(:,2);
y=alldata(:,3);
par = [z c w x y (1:totexps)'];
pars = sortrows(par,'descend');
isbttr = 1:totexps;
n=1;
while n<totexps
    n=n+1;
    isbttr(n)=pars(n,2)<min(pars(1:n-1,2));
 
 
end
isbtt = logical(isbttr);
fr = pars(isbtt,1:6);
nfr = pars(~isbtt,1:6);
% Divide data further into data from initial screen (L-)
% or from algorithm (T-)
Lfr = fr(fr(:,5)<11, 1:6); %??
Tfr = fr(fr(:,5)>10, 1:6);
Lnfr = nfr(nfr(:,5)<11, 1:6);
Tnfr = nfr(nfr(:,5)>10, 1:6);
figure
scatter(nfr(:,1),nfr(:,2))
hold on
scatter(fr(:,1),fr(:,2))
scatter(Lnfr(:,1),Lnfr(:,2),'filled')
scatter(Lfr(:,1),Lfr(:,2),'filled')
