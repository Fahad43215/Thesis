% Group selection - Cooperative zealots (y = 0.1) - bifurcation diagram
% Stag Hunt: R = 3, S = -1, T = 2, P = 0
clc; clear; close all;

%% Settings (change these)
R0 = 3;  S0 = -1;  T0 = 2;
yc = 0.1;                   % cooperative zealots
yd = 0;                   % defective zealots
values = linspace(1, 30, 3000);     % horizontal axis
marked = 1.5;                % value used in the time graph

%% Equilibria for every value
stable = nan(size(values));  unstable = nan(size(values));  zeroline = nan(size(values));
for i = 1:numel(values)
    ratio = values(i);
    m = 4;   n = m*ratio;        % m groups of size n
    R = R0*(m + n);   S = S0*n + R0*m;   T = T0*n;
    A = R - S - T;
    stable(i) = 1;
    v = -(S + R*yc)/A;
    if v > 0, unstable(i) = v;  zeroline(i) = 0; end
end

%% Plot
figure('Color','w'); hold on;
h1 = plot(values, stable, 'k', 'LineWidth', 3);
h2 = plot(values, unstable, 'k--', 'LineWidth', 2);
plot(values, zeroline, 'k', 'LineWidth', 3);
plot([marked marked], [-0.03 1.04], ':', 'Color', [0.12 0.31 0.47]);
xlim([values(1) values(end)]);  ylim([-0.03 1.04]);  box on;
xlabel('group ratio n/m');  ylabel('equilibrium x');
title('Group selection: Cooperative zealots (y = 0.1)');
set(gca, 'FontSize', 14);
set(get(gca,'Title'), 'FontSize', 12);
