% Run the Python simulator and load its telemetry into MATLAB.
% Set model = "transient" before running to use the 4-DOF solver.
if ~exist('model','var'), model = "qss"; end
model = validatestring(model, {'qss','transient'});
projectRoot = fileparts(mfilename('fullpath'));
cd(projectRoot)
[status, lapSummary] = system(sprintf(['python -m ev_lap_sim.run ' ...
    'examples/car_configs/fse_example.json examples/track_configs/autocross_fsae.json ' ...
    '--model %s'], model));
assert(status == 0, '%s', lapSummary)
disp(lapSummary)
telemetry = readtable(fullfile('output', ['FSE_Example_Autocross_Example_' model '.csv']));
figure('Name','EV Lap Time Simulator','Color','w')
tiledlayout(2,1)
nexttile
plot(telemetry.s, telemetry.v_kmh,'LineWidth',1.6)
title(['Autocross  |  ' upper(model)])
ylabel('Speed (km/h)')
grid on
nexttile
plot(telemetry.s, [telemetry.ax_g telemetry.ay_g],'LineWidth',1.2)
legend('Longitudinal','Lateral')
ylabel('Acceleration (g)')
xlabel('Distance (m)')
grid on
drawnow
fprintf('Loaded %d telemetry samples into MATLAB.\n',height(telemetry))
