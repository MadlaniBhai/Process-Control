clc ; clear all 
A1   = 20;
M   = 20;
C1   = 4;
Cp  = 0.07;
UA2 = 6.84;
ls  = 36.6;
lv  = 38.5;
u.F2   = 3.0;      % product flow rate [kg/min] updated
u.P100 = 185.06;    % steam pressure [kPa] updated
u.F200 = 250.0;    % cooling water flow rate [kg/min] updated
% Inputs — disturbance variables (nominal)
u.F1   = 11.5;     % feed flow rate [kg/min] updated
u.X1   = 7.0;      % feed composition [%] updated
u.T1   = 45.5;     % feed temperature [°C] updated
u.T200 = 25.0;     % cooling water inlet temp [°C]
u.F100 = 9.3;
u.F3   = 60.0;   % updated
%u.F5   = 8.0;
%u.Q200 = 307.9;
tspan = [0 800];
x0 = [2.25,20.0,45.0];          % initial conditions at steady state
options = odeset('RelTol',1e-6,'AbsTol',[1.0e-6 1.e-06 1.e-06]);
[t, x] = ode45(@evap_ode, tspan, x0, options, u);
figure(1)
plot(t, x(:, [2, 3, 1]), 'LineWidth', 2)
grid on
xlabel('t in Second)')
ylabel('x state of the system')
title('Initial state response Fig.(1)')
legend('X2(Product Composition)', 'P2(Operating Pressure)', 'L2(Separator level)')
xss = x(end,:);
save new_intss xss % concentration, level, pressure stabled but need opt
% (1.0971   26.8333   53.5953)