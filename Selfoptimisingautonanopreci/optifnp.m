%Unused 17/07/2024
classdef optifnp < handle

    properties
        LHSno
        totexps
        Results
        Conditions
        NewConditions
        NewResults
        alldata
    end

    methods(Static)
    end

    methods (Access = public)
        function LHSinitialisation(optifnp)
            opt = TSEMO_options;
            opt.NoOfBachSequential = 1;
            Limits.lb = [0 0 1]; % lower bound [orgcompsitionmin, aqueouscompmin, totflomin]
            Limits.ub = [100 100 25]; % upper bound [orgcompsitionmax, aqueouscompmax, totflomax]
            Limits.dx = [2 2 1]; % rounding bound = [orgcompsitionerr, aqueouscomperr, totfloerr] - the stepwise increase
            ALLDATA = struct;
            optifnp.LHSno = 5;
            optifnp.totexps = 15;

            LHS = lhsdesign(optifnp.LHSno,3);
            optifnp.Conditions = [];
            optifnp.Results = [];

            for i=1:numel(Limits.lb)
                optifnp.Conditions(:,i)  = LHS(:,i).*(Limits.ub(:,i)-Limits.lb(:,i))+Limits.lb(:,i);
                optifnp.Conditions(:,i) = round(optifnp.Conditions(:,i)./Limits.dx(:,i))*Limits.dx(:,i);

            end

            for it = 1:size(optifnp.Conditions,1)
                %Run the experiment here Kuda, the dlsresult script is adapted
                optifnp.Results(it,:) = dlsresult(optifnp.Conditions(it,1), optifnp.Conditions(it,2), optifnp.Conditions(it,3)); % This function generates results, its our phantom experiment for those conditions?
            end
            %Conditions = StartData(:,1:2);
            %Results = StartData(:,3:4);
        end
        %% Algorithm control for opt after LHS experiments
        function algoctrl(optifnp)
            for n = 1:optifnp.totexps-optifnp.LHSno
                ObjectiveFunctions = [-log(optifnp.Results(:,1)) (optifnp.Results(:,2))]; % one maximising one minimising?
                [optifnp.NewConditions] = TSEMO_V2_SOFR(optifnp.Conditions,ObjectiveFunctions,Limits.lb,Limits.ub,opt);


                for i= 1:numel(Limits.lb)
                    optifnp.NewConditions(:,i) = round(optifnp.NewConditions(:,i)./Limits.dx(:,i))*Limits.dx(:,i);
                end

                optifnp.Conditions=vertcat(optifnp.Conditions,optifnp.NewConditions);
                %send new conditions to platform control(in this case dlsresult)
                optifnp.NewResults = dlsresult(optifnp.NewConditions(1), optifnp.NewConditions(2), optifnp.NewConditions(3)); % this is the new result I get from my experiment after running those conditions no?
                optifnp.Results = vertcat(optifnp.Results,optifnp.NewResults);

            end

            %% Finishing each "optimisation" with alldata and HV

            optifnp.alldata = horzcat(optifnp.Conditions, optifnp.Results);
            sz = size(optifnp.alldata,1);
            for expno = 1:sz
                % Calculate hypervolume; the limits in the two [] locate the
                % anti-utopian point, so adjust as appropriate but only data generated
                % with the same values are directly comparable
                %HV_value=HV([-(alldata(1:expno,3)) alldata(1:expno,4)],[-1 1],[0 2]);
                HV_value=HV([-(optifnp.alldata(1:expno,4)) optifnp.alldata(1:expno,5)],[-100 0],[0 1]);
                optifnp.alldata(expno,6)=HV_value;
            end
            plotparetofront(optifnp.alldata,optifnp.LHSno,optifnp.totexps)
        end
    end
end
