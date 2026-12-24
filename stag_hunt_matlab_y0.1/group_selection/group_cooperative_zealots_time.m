% Group selection - Cooperative zealots (y = 0.1) - change over time
% Stag Hunt: R = 3, S = -1, T = 2, P = 0
clc; clear; close all;

%% Settings (change these)
R0 = 3;  S0 = -1;  T0 = 2;
ratio = 1.5;                 % mechanism value
yc = 0.1;                   % cooperative zealots
yd = 0;                   % defective zealots
starts = [0.02 0.06 0.12 0.2 0.3 0.45 0.6 0.8];   % starting fractions of cooperators
tmax = 9.2;                  % length of the time axis

%% Payoffs with this mechanism
m = 4;   n = m*ratio;        % m groups of size n
R = R0*(m + n);   S = S0*n + R0*m;   T = T0*n;

%% Model: rate of change of x
C  = @(x) max(x,1e-12) + yc;          % all who cooperate
D  = @(x) 1 - max(x,1e-12) + yd;      % all who defect
fC = @(x) (C(x)*R + D(x)*S)/(1 + yc + yd);
fD = @(x) (C(x)*T)/(1 + yc + yd);
f  = @(x) (C(x)*fC(x)*(1 - max(x,1e-12)) - D(x)*fD(x)*max(x,1e-12)) / (C(x)*fC(x) + D(x)*fD(x));

%% Solve (Runge-Kutta) and plot
t = linspace(0, tmax, 4001);  h = t(2) - t(1);
figure('Color','w'); hold on;
final = zeros(size(starts));
for j = 1:numel(starts)
    x = zeros(size(t));  x(1) = starts(j);
    for i = 1:numel(t)-1
        if x(i) <= 0, break; end      % once x reaches 0 it stays there
        k1 = f(x(i));           k2 = f(x(i) + h*k1/2);
        k3 = f(x(i) + h*k2/2);  k4 = f(x(i) + h*k3);
        x(i+1) = max(x(i) + h*(k1 + 2*k2 + 2*k3 + k4)/6, 0);
    end
    final(j) = x(end);
    if x(end) < 0.5, col = [0.75 0.22 0.17]; else, col = [0.12 0.31 0.47]; end
    plot(t, x, 'Color', col, 'LineWidth', 2);
end

%% Threshold line (dashed)
A = R - S - T;
if yd > 0
    B = A - S - (S + T)*yd;  Cq = -S*(1 + yd);  Dq = B^2 - 4*A*Cq;
    threshold = NaN;
    if Dq >= 0, threshold = (B - sqrt(Dq))/(2*A); end
else
    threshold = -(S + R*yc)/A;
end
if threshold > 0, plot([0 tmax], [threshold threshold], 'k--', 'LineWidth', 1.5); end

xlim([0 tmax]);  ylim([-0.03 1.04]);  box on;
xlabel('time');  ylabel('fraction of cooperators x');
title('Group selection: Cooperative zealots (y = 0.1), n/m = 1.5');
set(gca, 'FontSize', 14);
set(get(gca,'Title'), 'FontSize', 12);
