function results = run_simulink_demo(M,EbN0dB,phaseErrorDeg,cfo)
%RUN_SIMULINK_DEMO Run the generated symbol-level Simulink model.
arguments
    M (1,1) double = 8
    EbN0dB (1,1) double = 12
    phaseErrorDeg (1,1) double = 0
    cfo (1,1) double = 0
end
startup;
psk.validateM(M);
assignin('base','SIM_M',M);
assignin('base','SIM_EBN0_DB',EbN0dB);
assignin('base','SIM_PHASE_OFFSET',psk.phaseOffset(M));
assignin('base','SIM_PHASE_ERROR_DEG',phaseErrorDeg);
assignin('base','SIM_CFO',cfo);
root=fileparts(fileparts(mfilename('fullpath')));
modelFile=fullfile(root,'simulink','MPSK_Transceiver_Demo.slx');
if ~exist(modelFile,'file')
    build_simulink_model;
end
load_system(modelFile);
sim('MPSK_Transceiver_Demo');
errorFlag=evalin('base','sim_error_flag');
rxSymbol=evalin('base','sim_rx_symbol');
results.SER=mean(errorFlag(:));
results.M=M; results.EbN0dB=EbN0dB; results.phaseErrorDeg=phaseErrorDeg; results.CFO=cfo;
fprintf('Simulink demonstration SER = %.6g\n',results.SER);
figure('Color','w'); scatter(real(rxSymbol),imag(rxSymbol),8,'.'); axis equal; grid on;
xlabel('In-phase'); ylabel('Quadrature'); title(sprintf('%s received constellation',psk.modulationLabel(M)));
end
