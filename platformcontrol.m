% Control platform class, should be called from autonanov2 GUI
% currently works by calling other pump classes, and replicates commands to
% them, based on the pump type as defined from GUI. Newer pumps can be
% added if control scripts are also written as classes
classdef platformcontrol  < handle
    %
    properties (Access = public)
        waittime = 0.5;
        pumps
        pumptype = ''
        valvetype =''
        %If a new pump or valve is added, place here
        antisolvent_pump
        orgphase1_pump
        orgphase2_pump
        aux_pump
        valve
        sampvalve

    end
    methods (Static)
        % These methods are fixed to allow acquisition of shared properties
    end

    methods (Access = public)
        % These functions initialise the pumps and valves by assigning them to control
        % code and opening COMPorts, to add extra pumps get from here.
        function initialiseantisolvent(platformcontrol,pumptype,port,varargin)
            %First call an instance of the class to obtain pump list
            %12/06/24 platformcontrol.initialiseplatformcontrol(platformcontrol);
            %been commented out as pump type is coming from platform now,
            %initially it was strcmp(platformcontrol.pumptype,'Milligat HF')
            % initialises water pumps - depending on the systems these can
            % be specified in the properties first
            if strcmp(pumptype,"Jasco") == 1
                platformcontrol.antisolvent_pump = pump_jasco;
                platformcontrol.antisolvent_pump.openconnection(port); %testy here
                %fprintf("Pump type Jasco connected") test
                %platformcontrol.antisolvent_pump.setflowrate(8);
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.antisolvent_pump = pump_milligat;
                platformcontrol.antisolvent_pump.openconnection(port);
                %fprintf("Pump type Milligat HF connected") %test
                % will need to configure the chemyx pumps at some point
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.antisolvent_pump = pump_milligatlf;
                platformcontrol.antisolvent_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.antisolvent_pump = pump_chemyx4000x;
                platformcontrol.antisolvent_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.antisolvent_pump = pump_chemyx6000x;
                platformcontrol.antisolvent_pump.openconnection(port)
            else
                warning('Select correct aqueous phase pump');
            end
            %fprintf("Aqueous pump connected \n")
        end

        function  initialiseorgphase1(platformcontrol,pumptype, port,varargin)
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase1_pump = pump_jasco;
                platformcontrol.orgphase1_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase1_pump = pump_milligat;
                platformcontrol.orgphase1_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase1_pump = pump_milligatlf;
                platformcontrol.orgphase1_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase1_pump = pump_chemyx4000x;
                platformcontrol.orgphase1_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase1_pump = pump_chemyx6000x;
                platformcontrol.orgphase1_pump.openconnection(port);
            else
                warning('Select correct organic phase 1 pump');
            end
            %fprintf("Org phase 1 pump connected \n")
        end

        function initialiseorgphase2(platformcontrol, pumptype, port, varargin)
            % initialises org pumps - depending on the systems these can
            %be specified in the properties first
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase2_pump = pump_jasco;
                platformcontrol.orgphase2_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase2_pump = pump_milligat;
                platformcontrol.orgphase2_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase2_pump = pump_milligatlf;
                platformcontrol.orgphase2_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase2_pump = pump_chemyx4000x;
                platformcontrol.orgphase2_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase2_pump = pump_chemyx6000x;
                platformcontrol.orgphase2_pump.openconnection(port);
            else
                warning('Select correct organic phase 2 pump');
            end
            %fprintf("Org phase 2 pump connected \n")
        end

        function initialiseauxpump(platformcontrol, pumptype, port, varargin)
            % initialises org pumps - depending on the systems these can
            %be specified in the properties first
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.aux_pump = pump_jasco;
                platformcontrol.aux_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.aux_pump = pump_milligat;
                platformcontrol.aux_pump.openconnection(port);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.aux_pump = pump_milligatlf;
                platformcontrol.aux_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.aux_pump = pump_chemyx4000x;
                platformcontrol.orgphase2_pump.openconnection(port);
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.aux_pump = pump_chemyx6000x;
                platformcontrol.aux_pump.openconnection(port);
            else
                warning('Select correct auxiliary pump');
            end
            %fprintf("Org phase 2 pump connected \n")
        end

        function initialisevalve(platformcontrol,valvetype,port, varargin)
            if strcmp(valvetype,"Rheodyne 6") == 1
                platformcontrol.valve = valve_2rheodyne;
                platformcontrol.valve.openconnection(port);
            else
                warning('Select correct operation valve'); %testy
            end
        end

        %Functions to set flowrates,segmented into
        %flows for each pump type i.e. antisolvent, organic phases
        function setflowanti(platformcontrol,pumptype,port,flwrte,address,varargin)
            % Calls instances of pump list, and pump initialisation
            %platformcontrol.initialiseplatformcontrol(platformcontrol);
            %pumptype is being given as input from platform
            platformcontrol.initialiseantisolvent(pumptype,port,varargin);
            % tThe jasco especially will not work without initialisation
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte)
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
                %Investigate the milligats because
                %setflowanti(platformcontrol, 'COM4','B',0) is what works
            elseif strcmp(pumptype,'Milligat HF') == 1
                %platformcontrol.antisolvent_pump.setflowrate(port,flwrte,address,varargin)
                platformcontrol.antisolvent_pump.setflowrate(flwrte,address);
                %fprintf("Aq flowrate set ff \n")
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte,address,varargin)
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte)
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte)
            end
            %fprintf("Aq flowrate set \n")
        end

        %Setting organic phase flowrates
        function setfloworg1(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseorgphase1(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte)
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase1_pump.setflowrate(address,flwrte)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte)
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte)
            end
            %fprintf("Org 1 flowrate set \n")
        end

        function setfloworg2(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseorgphase2(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte)
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase2_pump.setflowrate(address,flwrte)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte)
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte)
            end
            %fprintf("Org 2 flowrate set \n")
        end

        %Setting auxiliary pump flowrates
        function setflowaux(platformcontrol,pumptype,port,flwrte,address,varargin)
            % Calls instances of pump list, and pump initialisation
            %platformcontrol.initialiseplatformcontrol(platformcontrol);
            %pumptype is being given as input from platform
            platformcontrol.initialiseauxpump(pumptype,port,varargin);
            % tThe jasco especially will not work without initialisation
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.aux_pump.setflowrate(flwrte)
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                %platformcontrol.antisolvent_pump.setflowrate(port,flwrte,address,varargin)
                platformcontrol.aux_pump.setflowrate(flwrte,address);
                %fprintf("Aux flowrate set ff \n")
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.aux_pump.setflowrate(flwrte,address,varargin)
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.aux_pump.setflowrate(flwrte)
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.aux_pump.setflowrate(flwrte)
            end
            %fprintf("Aq flowrate set \n")
        end

        %Functions to start pumps
        %Starts antisolventflow
        function startflowanti(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseantisolvent(pumptype, port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.antisolvent_pump.startpump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.antisolvent_pump.setflowrate(flwrte,address)
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.antisolvent_pump.startpump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.antisolvent_pump.startpump()
            end
            %fprintf("Aq Pump start \n")
        end
        % Start Org phase flows
        function startfloworg1(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseorgphase1(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase1_pump.startpump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase1_pump.setflowrate(flwrte,address)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase1_pump.startpump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase1_pump.startpump()
            end
            %fprintf("Org 1 flow start \n")
        end

        function startfloworg2(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseorgphase2(pumptype, port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase2_pump.startpump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase2_pump.setflowrate(flwrte,address)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase2_pump.startpump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase2_pump.startpump()
            end
            %fprintf("Org 2 flow start \n")
        end
        % Start aux flows
        function startflowaux(platformcontrol,pumptype,port,flwrte,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseauxpump(pumptype, port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.aux_pump.startpump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.aux_pump.setflowrate(flwrte,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.aux_pump.setflowrate(flwrte,address)
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.aux_pump.startpump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.aux_pump.startpump()
            end
            %fprintf("Aux Pump start \n")
        end

        %Functions to stop pumps
        function stopflowanti(platformcontrol,pumptype,port,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseantisolvent(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.antisolvent_pump.stoppump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.antisolvent_pump.setflowrate(0,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.antisolvent_pump.setflowrate(0,address)

            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.antisolvent_pump.stoppump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.antisolvent_pump.stoppump()
            end
            %fprintf("Aq flow stopped \n");
        end
        
        % Stop Org phase flows
        function stopfloworg1(platformcontrol,pumptype, port, address, varargin)
            % Calls instances of pump list, and pump initialisation

            platformcontrol.initialiseorgphase1(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase1_pump.stoppump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase1_pump.setflowrate(address,0);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase1_pump.setflowrate(address,0)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase1_pump.stoppump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase1_pump.stoppump()
            end
            %fprintf("Org 1 flow stopped \n");
        end
        
        function stopfloworg2(platformcontrol,pumptype, port, address, varargin)
            % Calls instances of pump list, and pump initialisation

            platformcontrol.initialiseorgphase2(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.orgphase2_pump.stoppump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.orgphase21_pump.setflowrate(address,0);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.orgphase2_pump.setflowrate(address,0)
                %these need to set for the different syringes
            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.orgphase2_pump.stoppump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.orgphase2_pump.stoppump()
            end
            %fprintf("Org 2 flow stopped \n");
        end
        % Stop aux pumps
        function stopflowaux(platformcontrol,pumptype,port,address, varargin)
            % Calls instances of pump list, and pump initialisation
            platformcontrol.initialiseauxpump(pumptype,port,varargin);
            if strcmp(pumptype,'Jasco') == 1
                platformcontrol.aux_pump.stoppump()
                %milligats will start if a flowrate is passed, so best leave
                %this option out for them for now
            elseif strcmp(pumptype,'Milligat HF') == 1
                platformcontrol.aux_pump.setflowrate(0,address);
            elseif strcmp(pumptype,'Milligat LF') == 1
                platformcontrol.aux_pump.setflowrate(0,address)

            elseif strcmp(pumptype,'Chemyx 4000X') == 1
                platformcontrol.aux_pump.stoppump()
            elseif strcmp(pumptype,'Chemyx 6000X') == 1
                platformcontrol.aux_pump.stoppump()
            end
            %fprintf("Aux flow stopped \n");
        end


        %% Rheodyne Valve controls

        function valveswitch1(platformcontrol,port,varargin)
            platformcontrol.valve = valve_2rheodyne;
            writeposition(platformcontrol.valve,port,1);
        end

        function valveswitch2(platformcontrol,port,varargin)
            platformcontrol.valve = valve_2rheodyne;
            writeposition(platformcontrol.valve,port,2);
        end

%         function valveswitch1(platformcontrol,varargin)
%             platformcontrol.valve = valve_2rheodyne;
%             platformcontrol.valve.writepos1
%         end
% 
%         function valveswitch2(platformcontrol,varargin)
%              platformcontrol.valve = valve_2rheodyne;
% %             platformcontrol.valve.writepos2
%         end
    end
end