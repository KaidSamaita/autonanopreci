filepath = "C:\Users\Kudakwashe\Desktop\Self optimising autonanopreci\training set.xlsx";
alldata = readmatrix(filepath);
%display(alldata)
Conditions = alldata(:,1:3);
objective1 = log(alldata(:,4));
objective2 = alldata(:,5);
ObjectiveFunctions = [-objective1 objective2]