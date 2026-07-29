% Condensed Jasco pump code driver

classdef pump_jasco < handle
    %{
    Connection class for interacting with Jasco Syringe Pumps using
    MATLAB. 
    %}
    properties
        jascoser %Jasco serial object
        waittime = 0.4 %Wait time before sending commands
    end
    methods
        function jasco = openconnection(jasco,port,varargin)
            % Create serialport object
            jasco.jascoser = serialport(port,4800);
            % Jasco RS232 serial port config
            set(jasco.jascoser,'DataBits',8);
            set(jasco.jascoser,'Parity','none');
            set(jasco.jascoser,'StopBits',1);
            set(jasco.jascoser,'FlowControl','none');
            configureTerminator(jasco.jascoser,'CR/LF','CR');
            set(jasco.jascoser,'Timeout',0.5);
        end

        function response  = sendcommand(jasco,command)
            %The commands sent to the serial object jaser
            %command:string
            % disp(command) for debug/feedback purposes but works ok
            fopen(jasco.jascoser);
            fprintf(jasco.jascoser,command);
            % delay before sending another command
            pause(jasco.waittime)
        end

        function response = setflowrate(jasco,flwrte, varargin)
           command = [num2str(flwrte) ' flowrate set'];
           % Send  out the command to writing function
           
           jasco.sendcommand(sprintf(command));
        end
        
        % Start pump
        function response = startpump(jasco, varargin)
            command = '0 pump set';
            jasco.sendcommand(sprintf(command));
        end
        % Stop pump
        function response = stoppump(jasco, varargin)
            command = '1 pump set';
            jasco.sendcommand(sprintf(command));
        end
        % setmax pressure
        function response = setmaxpressure(jasco,maxpress, varargin)
            command = [num2str(maxpress) 'pmax set'];
            jasco.sendcommand(sprintf(command));
        end

    end
end