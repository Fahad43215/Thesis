% Network reciprocity - Defective zealots (y = 0.1) - bifurcation diagram
% Stag Hunt: R = 3, S = -1, T = 2, P = 0
clc; clear; close all;

%% Settings (change these)
R0 = 3;  S0 = -1;  T0 = 2;
yc = 0;                   % cooperative zealots
yd = 0.1;                   % defective zealots
values = linspace(3.2, 35, 3000);     % horizontal axis
marked = 8;                % value used in the time graph

%% Equilibria for every value
stable = nan(size(values));  unstable = nan(size(values));  zeroline = nan(size(values));
for i = 1:numel(values)
    k = values(i);
    H = ((k + 1)*R0 - T0 + S0)/((k + 1)*(k - 2));
    R = R0;   S = S0 + H;   T = T0 - H;
    A = R - S - T;
    B = A - S - (S + T)*yd;  Cq = -S*(1 + yd);  Dq = B^2 - 4*A*Cq;
    if Dq >= 0 && (Cq < 0 || B > 0)
        stable(i) = min((B + sqrt(Dq))/(2*A), 1);
        v = (B - sqrt(Dq))/(2*A);
        if v > 0, unstable(i) = v; end
    end
    if S < 0, zeroline(i) = 0; end
end

%% Plot
figure('Color','w'); hold on;
h1 = plot(values, stable, 'k', 'LineWidth', 3);
h2 = plot(values, unstable, 'k--', 'LineWidth', 2);
plot(values, zeroline, 'k', 'LineWidth', 3);
plot([marked marked], [-0.03 1.04], ':', 'Color', [0.12 0.31 0.47]);
xlim([values(1) values(end)]);  ylim([-0.03 1.04]);  box on;
xlabel('number of neighbours k');  ylabel('equilibrium x');
title('Network reciprocity: Defective zealots (y = 0.1)');
set(gca, 'FontSize', 14);
set(get(gca,'Title'), 'FontSize', 12);
