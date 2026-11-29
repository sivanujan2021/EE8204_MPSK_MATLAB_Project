function startup()
%STARTUP Add the project folders to the MATLAB path.
root = fileparts(mfilename('fullpath'));
addpath(root);
addpath(fullfile(root, 'config'));
addpath(fullfile(root, 'experiments'));
addpath(fullfile(root, 'simulink'));
addpath(fullfile(root, 'tests'));
addpath(fullfile(root, 'src'));
fprintf('EE8204 M-PSK project initialized from:\n  %s\n', root);
end
