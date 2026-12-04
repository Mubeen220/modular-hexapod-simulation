function out = run_demo(options)
%RUN_DEMO Simulate the CAD assembly with neutral or alternating tripod motion.
arguments
    options.Mode (1,1) string {mustBeMember(options.Mode, ["tripod", "neutral"])} = "tripod"
    options.Period (1,1) double {mustBePositive, mustBeFinite} = 2
    options.Duration (1,1) double {mustBePositive, mustBeFinite} = 10
    options.Amplitudes (1,3) double {mustBeNonnegative, mustBeFinite} = [0.25, 0.35, 0.45]
end

modelFolder = fileparts(mfilename('fullpath'));
previousFolder = pwd;
restoreFolder = onCleanup(@() cd(previousFolder));
cd(modelFolder);

model = 'HexapodFULLWORKING';
load_system(fullfile(modelFolder, [model '.slx']));
HexapodFULLWORKING_DataFile;

input = Simulink.SimulationInput(model);
input = setVariable(input, 'smiData', smiData);
input = setModelParameter(input, 'StopTime', num2str(options.Duration, 17));
time = linspace(0, options.Duration, max(2, ceil(400 * options.Duration)))';
neutral = repmat([0, 2.6, 4.2], 6, 1);
neutral(2, 1) = pi;
neutral(5, 2) = 5.74;
jointNames = ["coxa", "femur", "tibia"];
directions = [-1, -1, 1];

for leg = 1:6
    phase = mod(time + (mod(leg, 2) == 0) * options.Period / 2, options.Period);
    swing = phase < options.Period / 2;
    profile = zeros(size(time));
    if options.Mode == "tripod"
        profile(swing) = sin(2 * pi * phase(swing) / options.Period);
    end
    angles = neutral(leg, :) + profile * (directions .* options.Amplitudes);
    for joint = 1:3
        name = sprintf('LEG%d_%s', leg, jointNames(joint));
        input = setVariable(input, name, [time, angles(:, joint)]);
    end
end

out = sim(input);
end
