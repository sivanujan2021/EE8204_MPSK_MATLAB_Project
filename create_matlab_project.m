function project = create_matlab_project()
%CREATE_MATLAB_PROJECT Create a MATLAB .prj file for this folder.
root = fileparts(mfilename('fullpath'));
try
    project = matlab.project.createProject(root);
    project.Name = "EE8204 M-PSK Communication Project";
    addPath(project, fullfile(root, 'src'));
    addPath(project, fullfile(root, 'config'));
    addPath(project, fullfile(root, 'experiments'));
    addPath(project, fullfile(root, 'simulink'));
    addPath(project, fullfile(root, 'tests'));
    fprintf('MATLAB project created at %s\n', root);
catch ME
    error('Could not create MATLAB project: %s', ME.message);
end
end
