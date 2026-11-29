function modelFile = build_simulink_model()
%BUILD_SIMULINK_MODEL Create a visual symbol-level M-PSK transceiver.
% The model uses only standard Simulink and MATLAB Function blocks.
if ~license('test','Simulink')
    error('Simulink is not installed or licensed.');
end
root = fileparts(fileparts(mfilename('fullpath')));
modelName = 'MPSK_Transceiver_Demo';
modelFile = fullfile(root,'simulink',modelName + ".slx");

if bdIsLoaded(modelName)
    close_system(modelName,0);
end
if exist(modelFile,'file')
    delete(modelFile);
end
new_system(modelName);
open_system(modelName);
set_param(modelName,'Solver','FixedStepDiscrete','FixedStep','1','StopTime','1999');

add_block('simulink/Sources/Uniform Random Number',[modelName '/Uniform Random'], ...
    'Minimum','0','Maximum','1','Seed','8204','SampleTime','1','Position',[30 80 130 110]);
add_block('simulink/Math Operations/Gain',[modelName '/Scale by M'], ...
    'Gain','SIM_M','Position',[165 75 250 115]);
add_block('simulink/Math Operations/Math Function',[modelName '/Floor'], ...
    'Operator','floor','Position',[285 75 350 115]);

add_block('simulink/Sources/Constant',[modelName '/M'], 'Value','SIM_M','Position',[275 160 335 190]);
add_block('simulink/Sources/Constant',[modelName '/Phase Reference'], 'Value','SIM_PHASE_OFFSET','Position',[260 215 350 245]);
add_block('simulink/Sources/Constant',[modelName '/Phase Error'], 'Value','SIM_PHASE_ERROR_DEG','Position',[475 205 555 235]);
add_block('simulink/Sources/Constant',[modelName '/CFO'], 'Value','SIM_CFO','Position',[490 250 550 280]);
add_block('simulink/Sources/Constant',[modelName '/EbN0'], 'Value','SIM_EBN0_DB','Position',[700 230 770 260]);

add_block('simulink/User-Defined Functions/MATLAB Function',[modelName '/MPSK Mapper'], 'Position',[390 65 510 125]);
add_block('simulink/User-Defined Functions/MATLAB Function',[modelName '/Phase and CFO'], 'Position',[585 65 700 125]);
add_block('simulink/User-Defined Functions/MATLAB Function',[modelName '/Complex AWGN'], 'Position',[760 65 875 125]);
add_block('simulink/User-Defined Functions/MATLAB Function',[modelName '/MPSK Demapper'], 'Position',[940 65 1060 125]);

setFunctionCode(modelName,'MPSK Mapper', [
"function y = fcn(idx,M,phaseOffset)" newline ...
"y = exp(1j*(phaseOffset + 2*pi*double(idx)/double(M)));" newline ...
"end"]);
setFunctionCode(modelName,'Phase and CFO', [
"function y = fcn(x,phaseDeg,cfo)" newline ...
"persistent n" newline ...
"if isempty(n), n = 0; end" newline ...
"y = x*exp(1j*(pi/180*phaseDeg + 2*pi*cfo*n));" newline ...
"n = n + 1;" newline ...
"end"]);
setFunctionCode(modelName,'Complex AWGN', [
"function y = fcn(x,M,EbN0dB)" newline ...
"k = log2(double(M));" newline ...
"gamma = 10^(double(EbN0dB)/10);" newline ...
"variance = 1/(k*gamma);" newline ...
"sigma = sqrt(variance/2);" newline ...
"y = x + sigma*(randn + 1j*randn);" newline ...
"end"]);
setFunctionCode(modelName,'MPSK Demapper', [
"function idxHat = fcn(y,M,phaseOffset)" newline ...
"phase = mod(angle(y)-phaseOffset,2*pi);" newline ...
"idxHat = mod(round(phase*double(M)/(2*pi)),double(M));" newline ...
"end"]);

add_block('simulink/Logic and Bit Operations/Relational Operator',[modelName '/Symbol Error'], ...
    'Operator','~=','Position',[1110 70 1175 115]);
add_block('simulink/Sinks/Display',[modelName '/Instantaneous Error'], 'Position',[1225 70 1300 110]);

workspaceBlocks = {
    'TxIndex','sim_tx_index',[370 320 455 350]
    'TxSymbol','sim_tx_symbol',[540 320 625 350]
    'RxSymbol','sim_rx_symbol',[880 320 965 350]
    'RxIndex','sim_rx_index',[1070 320 1155 350]
    'ErrorFlag','sim_error_flag',[1190 320 1275 350]
};
for i=1:size(workspaceBlocks,1)
    add_block('simulink/Sinks/To Workspace',[modelName '/' workspaceBlocks{i,1}], ...
        'VariableName',workspaceBlocks{i,2},'SaveFormat','Array','Position',workspaceBlocks{i,3});
end

add_block('simulink/Math Operations/Complex to Real-Imag',[modelName '/Complex to IQ'], ...
    'Output','Real and imag','Position',[900 160 970 210]);
add_block('simulink/Sinks/XY Graph',[modelName '/Received Constellation'], ...
    'Position',[1040 160 1150 240]);

add_line(modelName,'Uniform Random/1','Scale by M/1');
add_line(modelName,'Scale by M/1','Floor/1');
add_line(modelName,'Floor/1','MPSK Mapper/1');
add_line(modelName,'M/1','MPSK Mapper/2');
add_line(modelName,'Phase Reference/1','MPSK Mapper/3');
add_line(modelName,'MPSK Mapper/1','Phase and CFO/1');
add_line(modelName,'Phase Error/1','Phase and CFO/2');
add_line(modelName,'CFO/1','Phase and CFO/3');
add_line(modelName,'Phase and CFO/1','Complex AWGN/1');
add_line(modelName,'M/1','Complex AWGN/2');
add_line(modelName,'EbN0/1','Complex AWGN/3');
add_line(modelName,'Complex AWGN/1','MPSK Demapper/1');
add_line(modelName,'M/1','MPSK Demapper/2');
add_line(modelName,'Phase Reference/1','MPSK Demapper/3');
add_line(modelName,'Floor/1','Symbol Error/1');
add_line(modelName,'MPSK Demapper/1','Symbol Error/2');
add_line(modelName,'Symbol Error/1','Instantaneous Error/1');
add_line(modelName,'Floor/1','TxIndex/1');
add_line(modelName,'MPSK Mapper/1','TxSymbol/1');
add_line(modelName,'Complex AWGN/1','RxSymbol/1');
add_line(modelName,'MPSK Demapper/1','RxIndex/1');
add_line(modelName,'Symbol Error/1','ErrorFlag/1');
add_line(modelName,'Complex AWGN/1','Complex to IQ/1');
add_line(modelName,'Complex to IQ/1','Received Constellation/1');
add_line(modelName,'Complex to IQ/2','Received Constellation/2');

Simulink.BlockDiagram.arrangeSystem(modelName);
save_system(modelName,modelFile);
fprintf('Created Simulink model:\n  %s\n',modelFile);
end

function setFunctionCode(modelName,blockName,code)
root = sfroot;
chart = root.find('-isa','Stateflow.EMChart','Path',[modelName '/' blockName]);
if isempty(chart)
    error('Could not access MATLAB Function block %s.',blockName);
end
chart.Script = char(code);
end
