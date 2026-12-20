% Numerical simulations for Chapter 4: SVIR bacterial meningitis vaccination model.
clear; clc; close all;

outDir = 'Graphs';
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

baseParams = struct( ...
    'Lambda',  50,      ... % Recruitment rate
    'beta',    0.45,    ... % Transmission rate
    'nu',      0.20,    ... % Vaccination rate
    'gamma',   0.15,    ... % Recovery rate
    'mu',      0.00004, ... % Natural death rate
    'omega',   0.02,    ... % Waning immunity rate
    'epsilon', 0.10     ... % Vaccine failure rate
);

% Initial state: [S, V, I, R] (R_init = 0 to avoid clashing with basic reproduction number)
y0 = [900, 80, 20, 0];
tspan = [0, 100];

% Baseline dynamics (Figure 4.1)
[tBase, yBase] = ode45(@(t, y) SVIR_Model(t, y, baseParams), tspan, y0);

fig = figure('Color', 'w');
plot(tBase, yBase, 'LineWidth', 2.5);
legend({'Susceptible', 'Vaccinated', 'Infected', 'Recovered'}, 'Location', 'best');
styleAxes('Time (Days)', 'Population Size', 'Combined SVIR Dynamics');
exportFigure(fig, fullfile(outDir, 'Figure4_1.png'));

% Single-compartment trajectories (Figures 4.5 - 4.8)
compLabels = {'Susceptible', 'Vaccinated', 'Infected', 'Recovered'};
figNames   = {'Figure4_5.png', 'Figure4_6.png', 'Figure4_7.png', 'Figure4_8.png'};
for i = 1:4
    fig = figure('Color', 'w');
    plot(tBase, yBase(:, i), 'LineWidth', 2.5);
    styleAxes('Time (Days)', [compLabels{i} ' Population'], ...
        ['Variation of the ' compLabels{i} ' Population']);
    exportFigure(fig, fullfile(outDir, figNames{i}));
end

% Phase portrait (Figure 4.10)
fig = figure('Color', 'w');
plot(yBase(:, 1), yBase(:, 3), 'LineWidth', 2.5);
styleAxes('Susceptible Population', 'Infected Population', 'Phase Portrait of the SVIR Model');
exportFigure(fig, fullfile(outDir, 'Figure4_10.png'));

% One-at-a-time parameter sweeps on Infected compartment I(t)
runSweep(baseParams, tspan, y0, 'nu',      [0.05, 0.20, 0.50], '\nu', ...
    'Effect of Vaccination Rate', fullfile(outDir, 'Figure4_2.png'));

runSweep(baseParams, tspan, y0, 'epsilon', [0.00, 0.20, 0.40], '\epsilon', ...
    'Effect of Vaccine Failure', fullfile(outDir, 'Figure4_3.png'));

runSweep(baseParams, tspan, y0, 'omega',   [0.00, 0.02, 0.08], '\omega', ...
    'Effect of Waning Immunity', fullfile(outDir, 'Figure4_4.png'));

runSweep(baseParams, tspan, y0, 'beta',    [0.20, 0.45, 0.70], '\beta', ...
    'Effect of Transmission Rate', fullfile(outDir, 'Figure4_9.png'));

fprintf('Saved SVIR figures to %s/\n', outDir);

function runSweep(baseParams, tspan, y0, field, values, symbol, plotTitle, outPath)
    fig = figure('Color', 'w');
    hold on;
    labels = cell(1, numel(values));
    for k = 1:numel(values)
        p = baseParams;
        p.(field) = values(k);
        [t, y] = ode45(@(t, y) SVIR_Model(t, y, p), tspan, y0);
        plot(t, y(:, 3), 'LineWidth', 2.5);
        labels{k} = sprintf('%s = %.2f', symbol, values(k));
    end
    hold off;
    legend(labels, 'Location', 'best');
    styleAxes('Time (Days)', 'Infected Individuals', plotTitle);
    exportFigure(fig, outPath);
end

function styleAxes(xLabelText, yLabelText, titleText)
    grid on;
    box on;
    xlabel(xLabelText, 'FontSize', 14);
    ylabel(yLabelText, 'FontSize', 14);
    title(titleText, 'FontSize', 16);
    set(gca, 'Color', 'w', 'FontSize', 12, 'LineWidth', 1.2, 'XColor', 'k', 'YColor', 'k');
end

function exportFigure(fig, outPath)
    exportgraphics(fig, outPath, 'Resolution', 600);
    close(fig);
end
