function varargout = Paretomultix(varargin)
% PARETOMULTIX MATLAB code for Paretomultix.fig
%      PARETOMULTIX, by itself, creates a new PARETOMULTIX or raises the existing
%      singleton*.
%
%      H = PARETOMULTIX returns the handle to a new PARETOMULTIX or the handle to
%      the existing singleton*.
%
%      PARETOMULTIX('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PARETOMULTIX.M with the given input arguments.
%
%      PARETOMULTIX('Property','Value',...) creates a new PARETOMULTIX or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Paretomultix_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Paretomultix_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Paretomultix

% Last Modified by GUIDE v2.5 16-Jan-2024 16:50:01

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Paretomultix_OpeningFcn, ...
                   'gui_OutputFcn',  @Paretomultix_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before Paretomultix is made visible.
function Paretomultix_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Paretomultix (see VARARGIN)

% Choose default command line output for Paretomultix
if ~(nargin == 5)
    error('Incorrect number of input arguments')
elseif ~isnumeric(varargin{1}) || iscell(varargin{1}) ||...
        any(size(varargin{1}) ~= [8, 1]) ||...
        any(varargin{1} ~= round(varargin{1})) ||...
        any(varargin{1} < 0) || any(varargin{1} > 1)
    error('connectedObjects must be a 8x1 (column) vector of logical values (1s and 0s)')
elseif ~ishandle(varargin{2})
    error('Must Be A Valide Handle to the main CO2 GUI')
else
    % stashes away the data
    handles.connectedObjects = varargin{1};
    handles.MainGUI = varargin{2};
end

% Choose default command line output for KineticsGUI

%% Get All connected serial objects and commands from CO2GUI
%get serial object info from main CO2 GUI
%PolymerGUI string contains the Main CO2 GUI data 
objectConfig=getappdata(handles.MainGUI,'objectConfig');
objectTypes=getappdata(handles.MainGUI,'objectTypes');
%get the serial object names from this
names = {objectConfig.name};
%set empty value for linked objects
setappdata(hObject,'linked',zeros(8,8));
% gets names of pumps, min and max values, dx values from Pareto GUI for
% all 8 attachments 
for m = 1:8
    %get the type of object from the config setting
    type = objectConfig(m).type;
    class = objectTypes(type).class;
    nametag = sprintf('nametag%d', m); %define handle for name field to change
    checkbox = sprintf('checkbox%d', m); %define handle for checkbox to change
    min = sprintf('min%d', m); %define handle for min to change
    max = sprintf('max%d', m); %define handle for max to change
    dx = sprintf('dx%d', m); %define handle for dx to change
    serial = sprintf('serialObject%d', m); %define handle for serialobject to change
    set(handles.(nametag),'String',names{m}); % Changes Object Names
    % if it's not connected, disable the box
    if handles.connectedObjects(m)
        set(handles.(nametag), 'Enable', 'on')
        set(handles.(checkbox), 'Enable', 'on')
        set(handles.(min), 'Enable', 'on')
        set(handles.(max), 'Enable', 'on')
        set(handles.(dx), 'Enable', 'on')        
    end
    if handles.connectedObjects(m)
        if strcmp(class, 'loop')
        set(handles.(nametag), 'Enable', 'on')
        set(handles.(checkbox), 'Enable', 'Off')
        set(handles.(min), 'Enable', 'Off')
        set(handles.(max), 'Enable', 'Off')
        set(handles.(dx), 'Enable', 'Off')
        end
     % Only include functional pumps as optimisation objectives
       connected(m).name = names{m};
       connected(m).type = objectConfig(m).type;
       connected(m).sobjects = getappdata(handles.MainGUI,serial);
       connected(m).commands = objectTypes(type);
       if strcmp(names{m},'Dilution')
       connected(m).pumptype = 'Dilutuon';
       else
       connected(m).pumptype = 'pump';    
       end
    end
end

setappdata(hObject,'connected', connected);
 

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Paretomultix wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Paretomultix_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

% --- Executes on button press in Start.
function Start_Callback(hObject, eventdata, handles)
% hObject    handle to Start (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of Start
set(handles.Start,'Enable','off');
lb=[]; %empty numeric array for lb
ub=[]; %empty numeric array for ub
dx=[]; %empty numeric array for dx
connected = getappdata(handles.output, 'connected');
NumberObjects = 0;
PumpColumn = [];  %empty numeric array for Pump Column
PumpObjects =[];  %empty numeric array for PumpObjects
TempObjects = []; %empty numeric array for TempObjects
TempColumn = []; %empty numeric array for TempColumn
ReactVol = get(str2double(handles.ReactVol, 'String'));
SteadyVol = get(str2double(handles.SteadyVol, 'String'));


for i=1:9
    check = sprintf('checkbox%i',i); % collects all ticked checkboxes
    optimise = get(handles.(check),'Value'); %get check values 
    if optimise %if optimise? is checked
        NumberObjects = NumberObjects+1;  
        if connected(i).type == 4
            TempObjects = horzcat(TempObjects,connected(i));
            TempColumn = horzcat(TempColumn,NumberObjects);
            
        elseif connected(i).type == 7
            PumpObjects = horzcat(PumpObjects,connected(i));
            PumpColumn = horzcat(PumpColumn,NumberObjects);
  
        end
 %gets handles of min(i) where i is 1:8 and turns it into a double
        min= str2double(get(handles.(sprintf('min%i',i)),'String'));
        %gets handles of max(i) where i is 1:8 and turns it into a double
        max= str2double(get(handles.(sprintf('max%i',i)),'String'));
        %gets handles of dx(i) where i is 1:8 and turns it into a double
        step = str2double(get(handles.(sprintf('dx%i',i)),'String'));
        %concanate lb and min  to form a lower bount
        lb=horzcat(lb,min);
        ub=horzcat(ub,max);
        dx=horzcat(dx,step); 
    end    
end
%in the string 'Limits' define lb, ub and dx 
Limits.lb = lb;
Limits.ub = ub;
Limits.dx = dx;
Columns.TempColumn = TempColumn; %set Columns.TempColumn string
Columns.PumpColumn = PumpColumn; %set Columns.PumpColumn string
setappdata(handles.output,'Columns',Columns)%attach Columns string to app data
setappdata(handles.output,'Limits',Limits)%attach Limits string to app data
setappdata(handles.output,'PumpObjects',PumpObjects)%attach PumpObjects string to app data
setappdata(handles.output,'TempObjects',TempObjects)%attach TempObjects string to app data

NumberExperiments = str2double(get(handles.training, 'string')); %convert string from training data points to Number of Experiments 
LHS = lhsdesign(NumberExperiments,NumberObjects); %perform an LHS experiment where NumberExperiments and NumberObjects are defined from the GUI
%for 1:the number of lower bounds 
for i=1:numel(lb)
Conditions(:,i)  = LHS(:,i).*(ub(:,i)-lb(:,i))+lb(:,i); %find the conditions from multiplying all rows from colums 1:number of variables
Conditions(:,i) = round(Conditions(:,i)./dx(:,i))*dx(:,i); %rounds the conditions to the nearest integer value
end
Conditions = sortrows(Conditions,TempColumn);
setappdata(handles.output,'Conditions',Conditions)

%assign experimental conditions to String 'Experiments' 
for i=1:NumberExperiments % for 1 to the number of trainging experiments defined from the GUI
   Experiments(i).Temperature = Conditions(i,TempColumn); %Experiments.Temperature is the 1st column in Conditions 
   Experiments(i).RT = Conditions(i,PumpColumn);%Experiments.RT is the 2nd column in Conditions 
if numel(PumpColumn) == 1
    Experiments(i).Flowrate = ReactVol./Experiments(i).RT;
else 
    % get reservoir data
if  numel(PumpColumn) == 2 && strcmp(PumpColumn(1),'Reservoir 1')==1 %if the number of pumps selected is 2 and PumpObject1 is 'M/CTA'
        Conditions(i,PumpColumn)
end
    
   
    msgbox('Please define how to calculate Retention time for multiple pumps in code')
end
end
SteadyVol = str2double(get(handles.SteadyVol, 'String'));
for i = 1:NumberExperiments
    StartDelay = Experiments(i).RT*60*SteadyVol;
    ReactTimer(i) = timer('StartDelay', StartDelay ,...
        'TimerFcn', {@gpcrun,handles,i,Experiments(i).RT},...
        'ExecutionMode', 'singleShot',...
        'ObjectVisibility', 'off',...
        'BusyMode', 'drop','Name',sprintf('Reaction%c', i),'UserData',Conditions);
end
setappdata(handles.output,'ReactTimer',ReactTimer)
setappdata(handles.output,'Experiments',Experiments)
Iteration = 0;
ChangeExperiment(handles,Iteration)

%function to get data from polymer synthesis GUI
function getreservoirconc(handles)

Synthesis = getappdata(handles.output,'Synthesis');
reag3= Synthesis.Flow(3).FS;
reag2=Synthesis.Flow(2).FS;
reag1=Synthesis.Flow(1).FS;
deswtratio=Synthesis.deswt;
reswtratio=Synthesis.reswt;
setappdata(handles.output,'reag1',reag1)
setappdata(handles.output,'reag2',reag2)
setappdata(handles.output,'reag3',reag3)
setappdata(handles.output,'deswtratio',deswtratio)
setappdata(handles.output,'reswtratio',reswtratio)

function ChangeExperiment(handles,Iteration)
Experiments = getappdata(handles.output,'Experiments');
Iteration = Iteration+1;
MnData =  [0 0 0 0];
NMRData = [0 0];
try
MnData =  getappdata(handles.output,'MnData');
NMRData = getappdata(handles.output,'NMRData');
MatchData = MnData(:,1)== NMRData(:,1);
% This is where you define your objective functions to be passed to TS-EMO
% code later on
ObjectiveFunctions = [-NMRData(MatchData,2) MnData(MatchData,4)];
UpdateGraph(handles, ObjectiveFunctions)
catch Exception
end

if Iteration>numel(Experiments)
    Columns =getappdata(handles.output,'Columns');
    Conditions = getappdata(handles.output,'Conditions');
    Limits = getappdata(handles.output,'Limits');
    opt = TSEMO_options;                      
    opt.NoOfBachSequential = str2double(get(handles.predictnumber,'String'));      
    [NewConditions] = TSEMO_V2_SOFR(Conditions,ObjectiveFunctions,Limits.lb,Limits.ub,opt);
    for i= 1:numel(Limits.lb)
    NewConditions(:,i) = round(NewConditions(:,i)./Limits.dx(:,i))*Limits.dx(:,i);
    end
    NewConditions = unique(NewConditions,'rows');
    NewConditions = sortrows(NewConditions,Columns.TempColumn);
    Conditions = vertcat(Conditions,NewConditions);
    NewExp = size(NewConditions);
    setappdata(handles.output,'Conditions',Conditions)
  for i=1:NewExp(1)
        Experiments(end+1).RT = NewConditions(i,Columns.PumpColumn);
        Experiments(end).Temperature = NewConditions(i,Columns.TempColumn);
        ReactVol = str2double(get(handles.ReactVol,'String'));
        Experiments(end).Flowrate = ReactVol./Experiments(end).RT;
  end
  SteadyVol = str2double(get(handles.SteadyVol, 'String'));
  setappdata(handles.output,'Experiments',Experiments)
  ReactTimer = getappdata(handles.output,'ReactTimer');
  for i = Iteration:numel(Experiments)
    StartDelay = Experiments(i).RT*60*SteadyVol;
    ReactTimer(i) = timer('StartDelay', StartDelay ,...
        'TimerFcn', {@gpcrun,handles,i,Experiments(i).RT},...
        'ExecutionMode', 'singleShot',...
        'ObjectVisibility', 'off',...
        'BusyMode', 'drop','Name',sprintf('Reaction%c', i),'UserData',Conditions);
  end
  setappdata(handles.output,'ReactTimer',ReactTimer)
  SetTemp(handles, Experiments(Iteration),Iteration)
else
SetTemp(handles, Experiments(Iteration),Iteration)
end

set(handles.ExpNo, 'String', Iteration)
set(handles.CurrRT, 'String', Experiments(Iteration).RT)
set(handles.CurrTemp, 'String', Experiments(Iteration).Temperature)


function SetTemp(handles,Experiment,Iteration)
TempObjects = getappdata(handles.output,'TempObjects');
   for i =1:numel(TempObjects)
   tempobjwritesettemp(TempObjects(i).sobjects,Experiment.Temperature)
   end

CheckTemp = timer('Period', 10 ,...
        'TimerFcn', {@StableTemp,handles,TempObjects,Experiment,Iteration},...
        'ExecutionMode', 'fixedSpacing',...
        'ObjectVisibility', 'off',...
        'BusyMode', 'drop','Name','Check Temperature');
setappdata(handles.output,'CheckTemp',CheckTemp)    
start(CheckTemp)

function StableTemp(timerobj,~,handles,TempObjects,Experiment,Iteration)
    for i =1:numel(TempObjects)
        currentTemp(i) = tempobjcurrenttemp(TempObjects(i).sobjects);
    end
    if (Experiment.Temperature-0.5<currentTemp) && (currentTemp<Experiment.Temperature+0.5)
        stop(timerobj)
        delete(timerobj)
        WriteFlow(handles,Experiment,Iteration)
    end
    
function WriteFlow(handles,Experiment,Iteration)
    PumpObjects = getappdata(handles.output,'PumpObjects');
    for i =1:numel(PumpObjects)
       feval(str2func(PumpObjects(i).commands.('writeFlowCommand')), PumpObjects(i).sobjects, Experiment.Flowrate);
       feval(str2func(PumpObjects(i).commands.('startCommand')), PumpObjects(i).sobjects);
    end
       ReactTimer = getappdata(handles.output,'ReactTimer');
       start(ReactTimer(Iteration))


function SlowFlow(handles)
       PumpObjects = getappdata(handles.output,'PumpObjects');
        for i =1:numel(PumpObjects)
            feval(str2func(PumpObjects(i).commands.('writeFlowCommand')), PumpObjects(i).sobjects, 0.1);
            feval(str2func(PumpObjects(i).commands.('startCommand')), PumpObjects(i).sobjects);
        end
        
  
function gpcrun(timerobj,~,handles,iteration,RetentionTime)   
PolymerGUI = getappdata(handles.output,'PolymerGUI');
connected = getappdata(PolymerGUI.PolymerGUI,'connected');
stop(timerobj)
delete(timerobj);
% for i=1:numel(connected)
% if strcmp(connected(i).pumptype,'GPC')
%         feval(str2func(connected(i).commands.('writeFlowCommand')), connected(i).sobjects, 3.000);
%  end
% end
for i=1:numel(connected)
    if connected(i).type == 14
        feval(str2func('sampleloopobjsample'), connected(i).sobjects);
    end 
end
picodata = getappdata(PolymerGUI.MainGUI, 'picoData'); %get already collected picodata
picoDataTicker = getappdata(PolymerGUI.MainGUI, 'picoDataTicker');
picoDataTicker = picoDataTicker-1;
picodata = picodata(1:picoDataTicker, :);
StartTime = size(picodata);
SlowFlow(handles)
%Start NMR Scan
NMRCalibrate(handles,iteration)
% Collect GPC data
Collect = timer('StartDelay', 350,...
    'TimerFcn', {@gpccollect, handles, RetentionTime},...
    'ExecutionMode', 'singleshot',...
    'ObjectVisibility', 'off',...
    'BusyMode', 'queue', 'Name', 'GPC Collect','UserData',StartTime);
setappdata(handles.output,'collect',Collect)
start(Collect)

function gpccollect(timerobj,~,handles,RetentionTime)
% handles    structure with handles and user data (see GUIDATA)
%% Stop Timers and Slow GPC pump flow rate 
PolymerGUI = getappdata(handles.output,'PolymerGUI');
% connected = getappdata(handles.output,'connected');
StartTime = get(timerobj,'UserData');
stop(timerobj)
delete(timerobj);
% for i=1:numel(connected)
% if strcmp(connected(i).pumptype,'GPC')
%         feval(str2func(connected(i).commands.('writeFlowCommand')), connected(i).sobjects, 1.000);
%  end
% end
%% Collect RI response from PicoLogger
picodata = getappdata(PolymerGUI.MainGUI, 'picoData'); %get already collected picodata
picoDataTicker = getappdata(PolymerGUI.MainGUI, 'picoDataTicker');
picoDataTicker = picoDataTicker-1;
picodata = picodata(1:picoDataTicker, :);
EndTime = picoDataTicker;
gpctime = picodata(StartTime:EndTime,1);
gpctime = gpctime-gpctime(1,1);
gpctime = gpctime.*(24*3600);
gpcdata = picodata(StartTime:EndTime,2);
gpcdata = horzcat(gpctime,gpcdata);
%Store GPC Data acquired
chromatograms = getappdata(handles.output,'Chromatograms');
sx = size(chromatograms);
sy = size(gpcdata);
a = max(sx(1),sy(1));
chromatograms = [[chromatograms;zeros(abs([a 0]-sx))],[gpcdata;zeros(abs([a,0]-sy))]];
setappdata(handles.output,'Chromatograms',chromatograms)
    %processes MWdata
    [Mn ,Mp, PD] = GPCAnalysis(gpcdata);
    MnData = getappdata(handles.output,'MnData');
    if isempty(MnData)
        MnData = [RetentionTime Mn Mp PD];
    else
        NewData = [RetentionTime Mn Mp PD];
        MnData = vertcat(MnData,NewData);
    end
setappdata(handles.output,'MnData',MnData)
SaveData(handles)



function WriteNMR(NMRPort,Command)
fclose(NMRPort);
fopen(NMRPort);
fwrite(NMRPort,Command)

function NMRCalibrate(handles,iteration)
PolymerGUI = getappdata(handles.output,'PolymerGUI');
NMRPort = getappdata(PolymerGUI.PolymerGUI,'NMRPort');
NMRShimCommand = getappdata(PolymerGUI.PolymerGUI,'NMRShimCommand');
WriteNMR(NMRPort,NMRShimCommand)

StartScan = timer('StartDelay', 60,...
    'TimerFcn', {@NMRScan, handles,iteration},...
    'ExecutionMode', 'singleShot',...
    'ObjectVisibility', 'off',...
    'Name','Start NMR Scan',...
    'BusyMode', 'queue');
start(StartScan)

function NMRScan(timerobj,~,handles,iteration)
% handles    structure with handles and user data (see GUIDATA)
%Run Scan on NMR
delete(timerobj)
%Run Scan on NMR
PolymerGUI = getappdata(handles.output,'PolymerGUI');
NMRPort = getappdata(PolymerGUI.PolymerGUI,'NMRPort');
FileLocation = getappdata(PolymerGUI.PolymerGUI,'NMRSaveDirectory');
CurrentDirectory = dir(FileLocation);
NMRScanCommand = getappdata(PolymerGUI.PolymerGUI,'NMRScanCommand');
WriteNMR(NMRPort,NMRScanCommand{1})

MestReProcessing = timer('StartDelay', 70,...
    'TimerFcn', {@MestReProcess, handles, FileLocation, CurrentDirectory, iteration},...
    'ExecutionMode', 'singleShot',...
    'ObjectVisibility', 'off',...
    'Name','RunMestReProcessing',...
    'BusyMode', 'drop');
setappdata(handles.output,'MestReProcessing',MestReProcessing)
start(MestReProcessing)

function MestReProcess(~,~,handles,FileLocation,OldDirectory,iteration)
% handles    structure with handles and user data (see GUIDATA)

%% Process NMR 
CurrentDirectory = dir(FileLocation);
ExportedSpectraPath = {};
i=0;
oldfiles = numel(OldDirectory);
newfiles = numel(CurrentDirectory);
if newfiles>oldfiles
    for newFile = oldfiles+1:newfiles
        SpectraLocation = strcat(FileLocation,'/',CurrentDirectory(newFile).name);
        NoEnhanced=strcat(SpectraLocation,'/data.1d');
        NewEnhanced=strcat(SpectraLocation,'/Enhanced/data1.1d');
        movefile(NoEnhanced,NewEnhanced);
        TemplateID = fopen('AutoProcess.txt');
        MestReScriptTemplate = fscanf(TemplateID,'%c');
        fclose(TemplateID);
        MestReScriptTemplate = strrep(MestReScriptTemplate,FileLocation,SpectraLocation);
        ScriptID = fopen('AutoProcess.qs','w');
        fprintf(ScriptID,'%c',MestReScriptTemplate);
        fclose(ScriptID);
        system('"C:\Program Files\Mestrelab Research S.L\MestReNova\MestReNova.exe" "C:\Users\Spinsolve\Documents\MATLAB\Badger\PolymerSynthesis\AutoProcess.qs" -sf "AutoProcess"')
        i=i+1;
        ExportedSpectraPath{1} = sprintf('%c',SpectraLocation,'/exported.txt');
    end
    
SpectraProcessTimer = timer('StartDelay', 30,...
    'TimerFcn', {@ProcessNMR, handles, ExportedSpectraPath, iteration},...
    'ExecutionMode', 'singleShot',...
    'ObjectVisibility', 'off',...
    'Name','ProcessExportedMestReSpectra',...
    'BusyMode', 'drop');
setappdata(handles.output,'SpectraProcessTimer',SpectraProcessTimer)
start(SpectraProcessTimer)  
MestReProcessing = getappdata(handles.output,'MestReProcessing');
stop(MestReProcessing)
delete(MestReProcessing)
end

function ProcessNMR(timeobj,~,handles,ExportedSpectraPath,iteration)
% handles    structure with handles and user data (see GUIDATA)
stop(timeobj)
delete(timeobj)
for i=1:numel(ExportedSpectraPath)
    Spectra = dlmread(ExportedSpectraPath{i});
    Conversion = getNMRConversion(Spectra);
    Conversion = Conversion*100;
end
Experiments = getappdata(handles.output,'Experiments');
SampleTime = Experiments(iteration).RT;
NMRData = [SampleTime Conversion];
OldNMRData = getappdata(handles.output,'NMRData');
NMRData = vertcat(OldNMRData,NMRData);
setappdata(handles.output,'NMRData',NMRData)
%% Next Experiment
Experiments = getappdata(handles.output,'Experiments');
if iteration == numel(Experiments)
WaitTimer = timer('StartDelay', 300,...
    'TimerFcn', {@GPCWait, handles, iteration},...
    'ExecutionMode', 'singleShot',...
    'ObjectVisibility', 'off',...
    'Name','GPC Wait',...
    'BusyMode', 'drop');
start(WaitTimer)
else
ChangeExperiment(handles,iteration)
end

function GPCWait(timerobj,~,handles,iteration)
delete(timerobj)
ChangeExperiment(handles,iteration)

function SaveData(handles)
PolymerGUI = getappdata(handles.output,'PolymerGUI');
FileLocation = getappdata(PolymerGUI.PolymerGUI,'NMRSaveDirectory');
idcs   = strfind(FileLocation,'/');
newdir = FileLocation(1:idcs(end)-1);
SaveLocation = strcat(newdir,'/ExportedParetoData.xlsx');
chromatograms = getappdata(handles.output,'Chromatograms');
MnData =  getappdata(handles.output,'MnData');
NMRData = getappdata(handles.output,'NMRData');
Conditions = getappdata(handles.output,'Conditions');
xlswrite(SaveLocation,Conditions,'Experiments');
if ~isempty(NMRData)
xlswrite(SaveLocation,NMRData,'NMRData');
end
if ~isempty(chromatograms)
xlswrite(SaveLocation,chromatograms,'GPC chromatograms');
end
if ~isempty(MnData)
    xlswrite(SaveLocation,MnData,'MnData');
end


function UpdateGraph(handles, Data)
NumberofInputs = size(Data);
if NumberofInputs(2) == 2
scatter(handles.axes2, -Data(:,1),Data(:,2),50,'filled')
XMin = 0;
XMax = 100;
% YMin = 1;
% YMax = max(Data(:,2));
set(handles.axes2,'Xlim',[0 100])
set(handles.axes2,'Ylim',[1 1.8])
else
end
% --- Executes on button press in SaveData.
function SaveData_Callback(hObject, eventdata, handles)
% hObject    handle to SaveData (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
SaveData(handles)


function SteadyVol_Callback(hObject, eventdata, handles)
% hObject    handle to SteadyVol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of SteadyVol as text
%        str2double(get(hObject,'String')) returns contents of SteadyVol as a double


% --- Executes during object creation, after setting all properties.
function SteadyVol_CreateFcn(hObject, eventdata, handles)
% hObject    handle to SteadyVol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function ReactVol_Callback(hObject, eventdata, handles)
% hObject    handle to ReactVol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of ReactVol as text
%        str2double(get(hObject,'String')) returns contents of ReactVol as a double


% --- Executes during object creation, after setting all properties.
function ReactVol_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ReactVol (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in checkbox1.
function checkbox1_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox1


% --- Executes on button press in checkbox2.
function checkbox2_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox2


% --- Executes on button press in checkbox3.
function checkbox3_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox3


% --- Executes on button press in checkbox4.
function checkbox4_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox4
checkboxStatus1 = get(hObject,'Value');
if checkboxStatus1 == 1
    set(handles.wtpa, 'Enable', 'off')
elseif checkboxStatus1 == 0
    set(handles.wtpa, 'Enable', 'on')
end

% --- Executes on button press in checkbox5.
function checkbox5_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox5


% --- Executes on button press in checkbox6.
function checkbox6_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox6


% --- Executes on button press in checkbox7.
function checkbox7_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox7


% --- Executes on button press in checkbox8.
function checkbox8_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox8



function min1_Callback(hObject, eventdata, handles)
% hObject    handle to min1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min1 as text
%        str2double(get(hObject,'String')) returns contents of min1 as a double


% --- Executes during object creation, after setting all properties.
function min1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min2_Callback(hObject, eventdata, handles)
% hObject    handle to min2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min2 as text
%        str2double(get(hObject,'String')) returns contents of min2 as a double


% --- Executes during object creation, after setting all properties.
function min2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min3_Callback(hObject, eventdata, handles)
% hObject    handle to min3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min3 as text
%        str2double(get(hObject,'String')) returns contents of min3 as a double


% --- Executes during object creation, after setting all properties.
function min3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min4_Callback(hObject, eventdata, handles)
% hObject    handle to min4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min4 as text
%        str2double(get(hObject,'String')) returns contents of min4 as a double


% --- Executes during object creation, after setting all properties.
function min4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min5_Callback(hObject, eventdata, handles)
% hObject    handle to min5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min5 as text
%        str2double(get(hObject,'String')) returns contents of min5 as a double


% --- Executes during object creation, after setting all properties.
function min5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min6_Callback(hObject, eventdata, handles)
% hObject    handle to min6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min6 as text
%        str2double(get(hObject,'String')) returns contents of min6 as a double


% --- Executes during object creation, after setting all properties.
function min6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min7_Callback(hObject, eventdata, handles)
% hObject    handle to min7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min7 as text
%        str2double(get(hObject,'String')) returns contents of min7 as a double


% --- Executes during object creation, after setting all properties.
function min7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function min8_Callback(hObject, eventdata, handles)
% hObject    handle to min8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min8 as text
%        str2double(get(hObject,'String')) returns contents of min8 as a double


% --- Executes during object creation, after setting all properties.
function min8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max1_Callback(hObject, eventdata, handles)
% hObject    handle to max1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max1 as text
%        str2double(get(hObject,'String')) returns contents of max1 as a double


% --- Executes during object creation, after setting all properties.
function max1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max2_Callback(hObject, eventdata, handles)
% hObject    handle to max2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max2 as text
%        str2double(get(hObject,'String')) returns contents of max2 as a double


% --- Executes during object creation, after setting all properties.
function max2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max3_Callback(hObject, eventdata, handles)
% hObject    handle to max3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max3 as text
%        str2double(get(hObject,'String')) returns contents of max3 as a double


% --- Executes during object creation, after setting all properties.
function max3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max4_Callback(hObject, eventdata, handles)
% hObject    handle to max4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max4 as text
%        str2double(get(hObject,'String')) returns contents of max4 as a double


% --- Executes during object creation, after setting all properties.
function max4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max5_Callback(hObject, eventdata, handles)
% hObject    handle to max5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max5 as text
%        str2double(get(hObject,'String')) returns contents of max5 as a double


% --- Executes during object creation, after setting all properties.
function max5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max6_Callback(hObject, eventdata, handles)
% hObject    handle to max6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max6 as text
%        str2double(get(hObject,'String')) returns contents of max6 as a double


% --- Executes during object creation, after setting all properties.
function max6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max7_Callback(hObject, eventdata, handles)
% hObject    handle to max7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max7 as text
%        str2double(get(hObject,'String')) returns contents of max7 as a double


% --- Executes during object creation, after setting all properties.
function max7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max8_Callback(hObject, eventdata, handles)
% hObject    handle to max8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max8 as text
%        str2double(get(hObject,'String')) returns contents of max8 as a double


% --- Executes during object creation, after setting all properties.
function max8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx1_Callback(hObject, eventdata, handles)
% hObject    handle to dx1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx1 as text
%        str2double(get(hObject,'String')) returns contents of dx1 as a double


% --- Executes during object creation, after setting all properties.
function dx1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx2_Callback(hObject, eventdata, handles)
% hObject    handle to dx2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx2 as text
%        str2double(get(hObject,'String')) returns contents of dx2 as a double


% --- Executes during object creation, after setting all properties.
function dx2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx3_Callback(hObject, eventdata, handles)
% hObject    handle to dx3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx3 as text
%        str2double(get(hObject,'String')) returns contents of dx3 as a double


% --- Executes during object creation, after setting all properties.
function dx3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx4_Callback(hObject, eventdata, handles)
% hObject    handle to dx4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx4 as text
%        str2double(get(hObject,'String')) returns contents of dx4 as a double


% --- Executes during object creation, after setting all properties.
function dx4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx5_Callback(hObject, eventdata, handles)
% hObject    handle to dx5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx5 as text
%        str2double(get(hObject,'String')) returns contents of dx5 as a double


% --- Executes during object creation, after setting all properties.
function dx5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx6_Callback(hObject, eventdata, handles)
% hObject    handle to dx6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx6 as text
%        str2double(get(hObject,'String')) returns contents of dx6 as a double


% --- Executes during object creation, after setting all properties.
function dx6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx7_Callback(hObject, eventdata, handles)
% hObject    handle to dx7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx7 as text
%        str2double(get(hObject,'String')) returns contents of dx7 as a double


% --- Executes during object creation, after setting all properties.
function dx7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx8_Callback(hObject, eventdata, handles)
% hObject    handle to dx8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx8 as text
%        str2double(get(hObject,'String')) returns contents of dx8 as a double


% --- Executes during object creation, after setting all properties.
function dx8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function predictnumber_Callback(hObject, eventdata, handles)
% hObject    handle to predictnumber (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of predictnumber as text
%        str2double(get(hObject,'String')) returns contents of predictnumber as a double


% --- Executes during object creation, after setting all properties.
function predictnumber_CreateFcn(hObject, eventdata, handles)
% hObject    handle to predictnumber (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function training_Callback(hObject, eventdata, handles)
% hObject    handle to training (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of training as text
%        str2double(get(hObject,'String')) returns contents of training as a double


% --- Executes during object creation, after setting all properties.
function training_CreateFcn(hObject, eventdata, handles)
% hObject    handle to training (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function ExpNo_Callback(hObject, eventdata, handles)
% hObject    handle to ExpNo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of ExpNo as text
%        str2double(get(hObject,'String')) returns contents of ExpNo as a double


% --- Executes during object creation, after setting all properties.
function ExpNo_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ExpNo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function CurrRT_Callback(hObject, eventdata, handles)
% hObject    handle to CurrRT (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of CurrRT as text
%        str2double(get(hObject,'String')) returns contents of CurrRT as a double


% --- Executes during object creation, after setting all properties.
function CurrRT_CreateFcn(hObject, eventdata, handles)
% hObject    handle to CurrRT (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function CurrTemp_Callback(hObject, eventdata, handles)
% hObject    handle to CurrTemp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of CurrTemp as text
%        str2double(get(hObject,'String')) returns contents of CurrTemp as a double


% --- Executes during object creation, after setting all properties.
function CurrTemp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to CurrTemp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in Stop.
function Stop_Callback(hObject, eventdata, handles)
% hObject    handle to Stop (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.Start,'Enable','on');
ReactTimer = getappdata(handles.output,'ReactTimer');
delete(ReactTimer)
SaveData(handles)
MnData = [];
Chromatograms = [];
NMRData = [];
setappdata(handles.output,'NMRData',NMRData)
setappdata(handles.output,'MnData',MnData)
setappdata(handles.output,'Chromatograms',Chromatograms)



function Flowr1_Callback(hObject, eventdata, handles)
% hObject    handle to Flowr1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Flowr1 as text
%        str2double(get(hObject,'String')) returns contents of Flowr1 as a double


% --- Executes during object creation, after setting all properties.
function Flowr1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Flowr1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Flowr3_Callback(hObject, eventdata, handles)
% hObject    handle to Flowr3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Flowr3 as text
%        str2double(get(hObject,'String')) returns contents of Flowr3 as a double


% --- Executes during object creation, after setting all properties.
function Flowr3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Flowr3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Flowr4_Callback(hObject, eventdata, handles)
% hObject    handle to Flowr4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Flowr4 as text
%        str2double(get(hObject,'String')) returns contents of Flowr4 as a double


% --- Executes during object creation, after setting all properties.
function Flowr4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Flowr4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in monconc.
function monconc_Callback(hObject, eventdata, handles)
% hObject    handle to monconc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of monconc
newValue = get(hObject,'Value');
if newValue
    % defines the fields
    enableProperty = 'on';
    status = 'Ready to connect';
else
    enableProperty = 'off';
    status = 'Disabled';
end

set([   handles.nametag1;...
        handles.min1;...
        handles.max1;... 
        handles.dx1], 'Enable', enableProperty)


% --- Executes on button press in ctaconc.
function ctaconc_Callback(hObject, eventdata, handles)
% hObject    handle to ctaconc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of ctaconc


% --- Executes on button press in iniconc.
function iniconc_Callback(hObject, eventdata, handles)
% hObject    handle to iniconc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of iniconc


% --- Executes on button press in RTcb.
function RTcb_Callback(hObject, eventdata, handles)
% hObject    handle to RTcb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of RTcb


% --- Executes on button press in tempcb.
function tempcb_Callback(hObject, eventdata, handles)
% hObject    handle to tempcb (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of tempcb


% --- Executes on button press in checkbox22.
function checkbox22_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox22



function min9_Callback(hObject, eventdata, handles)
% hObject    handle to min9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min9 as text
%        str2double(get(hObject,'String')) returns contents of min9 as a double


% --- Executes during object creation, after setting all properties.
function min9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function max9_Callback(hObject, eventdata, handles)
% hObject    handle to max9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of max9 as text
%        str2double(get(hObject,'String')) returns contents of max9 as a double


% --- Executes during object creation, after setting all properties.
function max9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to max9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dx9_Callback(hObject, eventdata, handles)
% hObject    handle to dx9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dx9 as text
%        str2double(get(hObject,'String')) returns contents of dx9 as a double


% --- Executes during object creation, after setting all properties.
function dx9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dx9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in checkbox9.
function checkbox9_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox9
checkboxStatus = get(hObject,'Value');
if checkboxStatus == 1
    set(handles.RTStatic, 'Enable', 'off')
elseif checkboxStatus == 0
    set(handles.RTStatic, 'Enable', 'on')
end


function RTStatic_Callback(hObject, eventdata, handles)
% hObject    handle to RTStatic (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of RTStatic as text
%        str2double(get(hObject,'String')) returns contents of RTStatic as a double


% --- Executes during object creation, after setting all properties.
function RTStatic_CreateFcn(hObject, eventdata, handles)
% hObject    handle to RTStatic (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function wtpa_Callback(hObject, eventdata, handles)
% hObject    handle to wtpa (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of wtpa as text
%        str2double(get(hObject,'String')) returns contents of wtpa as a double


% --- Executes during object creation, after setting all properties.
function wtpa_CreateFcn(hObject, eventdata, handles)
% hObject    handle to wtpa (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --------------------------------------------------------------------
function Untitled_1_Callback(hObject, eventdata, handles)
% hObject    handle to Untitled_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --------------------------------------------------------------------
function Untitled_2_Callback(hObject, eventdata, handles)
% hObject    handle to Untitled_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on selection change in algorithm.
function algorithm_Callback(hObject, eventdata, handles)
% hObject    handle to algorithm (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns algorithm contents as cell array
%        contents{get(hObject,'Value')} returns selected item from algorithm


% --- Executes during object creation, after setting all properties.
function algorithm_CreateFcn(hObject, eventdata, handles)
% hObject    handle to algorithm (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in direct.
function direct_Callback(hObject, eventdata, handles)
% hObject    handle to direct (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
dir = uigetdir();
set(handles.directory, 'String', dir)




function directory_Callback(hObject, eventdata, handles)
% hObject    handle to directory (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of directory as text
%        str2double(get(hObject,'String')) returns contents of directory as a double


% --- Executes during object creation, after setting all properties.
function directory_CreateFcn(hObject, eventdata, handles)
% hObject    handle to directory (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit74_Callback(hObject, eventdata, handles)
% hObject    handle to edit74 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit74 as text
%        str2double(get(hObject,'String')) returns contents of edit74 as a double


% --- Executes during object creation, after setting all properties.
function edit74_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit74 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
