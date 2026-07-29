% Condensed Milligat pump code driver, for low flow pumps
% To test:
% milligatlf = openconnection(pump_milligatlf, 'COM4')
% setflow(milligat, 3, 'A')
% stoppump(milligat, 0, 'A')
% Code to test pump address in coolterm is *PR DN, *PR DN = 'A'
classdef pump_milligatlf < handle
    %{
    Connection class for interacting with Milligat pumps using
    MATLAB. 
    %}

    properties
        milligatser %milligat serial object
        waittime = 0.4 %Wait time before sending commands
    end
    methods
        function milligat = openconnection(milligat,port, varargin)
            % This is where we can add more milligat pumps as necessary
            % Create serialport object
            milligat.milligatser = serialport(port,9600);
            set(milligat.milligatser,'DataBits',8);
            set(milligat.milligatser,'Parity','none');
            set(milligat.milligatser,'StopBits',1);
            set(milligat.milligatser,'FlowControl','none');
            set(milligat.milligatser,'Timeout',2);
            %disp ("Milligat Pump connected")
        end

        function response  = sendcommand(milligat,command)
            %The commands sent to the serial object jaser
            %command:string
            % disp(command) for debug/feedback purposes but works ok
            fopen(milligat.milligatser);
            fprintf(milligat.milligatser,command);
            %disp(command) this tests code where it was glitching
            % delay before sending another command
            pause(milligat.waittime)
        end
% the order in which variables are sent and received is important for
% milligats
        function response = setflowrate(milligat,flwrte,address,varargin)
            correctedflow = round(flwrte*81067);% 
            command = [address 'SL=' num2str(correctedflow) '\r\n'];
            % Send  out the command to writing function
           % disp(command)
            milligat.sendcommand(sprintf(command));
        end

        % Start pump
        function response = startpump(milligat,address,flwrte, varargin)
            correctedflow = round(flwrte*81067);
            command = [address 'SL=' num2str(correctedflow) '\r\n'];
            % Send  out the command to writing function
            milligat.sendcommand(sprintf(command));
        end
        % Stop pump
        function response = stoppump(milligat,address, varargin)
            command = [address 'SL=' num2str(0) '\r\n'];
            milligat.sendcommand(sprintf(command));
        end

    end
end