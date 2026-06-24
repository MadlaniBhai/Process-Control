% Inputs — manipulated variables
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
u.F5   = 8.0;
u.Q200 = 307.9;
tspan = [0 800];
load new_intss;
x0 = xss;          % initial conditions at steady state
options = odeset('RelTol',1e-6,'AbsTol',[1.0e-6 1.e-06 1.e-06]);
[t, x] = ode45(@evap_ode, tspan, x0, options, u);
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
% FIGURE 2 — Scenario (a): +/- 10% step in F1 (feed flow rate)
% A  step change of   +10 %  in the feed flow rate 
u.F1 = u.F1 * 1.1; 
[t10,x10]= ode45(@evap_ode,tspan,x0,options,u);
% A  step change of   -10 %  in the feed flow rate 
u.F1 = u.F1  * 0.9; 
[t11,x11]= ode45(@evap_ode,tspan,x0,options,u);
figure(2)
subplot(3,1,1)
plot(t10, x10(:,2), 'b-',  'LineWidth', 1.5), hold on
plot(t11, x11(:,2), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('X2 (Product Composition)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
title('Disturbance case in feed flow rate, F1')
subplot(3,1,2)
plot(t10, x10(:,3), 'b-',  'LineWidth', 1.5), hold on
plot(t11, x11(:,3), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('P2 (Operating Pressure)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
subplot(3,1,3)
plot(t10, x10(:,1), 'b-',  'LineWidth', 1.5), hold on
plot(t11, x11(:,1), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('L2 (Separator level)')
xlabel('time in s')
legend('10 % increase', '10 % decrease', 'Location', 'east')
sgtitle('Fig. 2: Disturbance case, +/- 10% in the feed flow rate, F1')
% FIGURE 3 — Scenario (b): +/- 5% step in X1 (feed composition)
% A  step change of   +5 %  in the feed composition
u.X1 = u.X1 * 1.05;
[t12,x12]= ode45(@evap_ode,tspan,x0,options,u);
% A  step change of   -5 %  in the feed composition
u.X1 = u.X1 * 0.95; 
[t13,x13]= ode45(@evap_ode,tspan,x0,options,u);
figure(3)
subplot(3,1,1)
plot(t12, x12(:,2), 'b-',  'LineWidth', 1.5), hold on
plot(t13, x13(:,2), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('X2 (Product Composition)')
legend('5 % increase', '5 % decrease', 'Location', 'east')
title('Disturbance case in feed composition, X1')
subplot(3,1,2)
plot(t12, x12(:,3), 'b-',  'LineWidth', 1.5), hold on
plot(t13, x13(:,3), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('P2 (Operating Pressure)')
legend('5 % increase', '5 % decrease', 'Location', 'east')
subplot(3,1,3)
plot(t12, x12(:,1), 'b-',  'LineWidth', 1.5), hold on
plot(t13, x13(:,1), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('L2 (Separator level)')
xlabel('time in s')
legend('5 % increase', '5 % decrease', 'Location', 'east')
sgtitle('Fig. 3: Disturbance case, +/- 5% in the feed composition, X1')
% FIGURE 4 — Scenario (c): +/- 10% step in F200 (cooling water flow rate)
% A  step change of   +10 %  in the c.water flow rate 
u.F200 = u.F200 * 1.1; 
[t14,x14]= ode45(@evap_ode,tspan,x0,options,u);
% A  step change of   -10 %  in the c.water flow rate 
u.F200 = u.F200 * 0.9;
[t15,x15]= ode45(@evap_ode,tspan,x0,options,u);
figure(4)
subplot(3,1,1)
plot(t14, x14(:,2), 'b-',  'LineWidth', 1.5), hold on
plot(t15, x15(:,2), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('X2 (Product Composition)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
title('Disturbance case in cooling water flow rate, F200')
subplot(3,1,2)
plot(t14, x14(:,3), 'b-',  'LineWidth', 1.5), hold on
plot(t15, x15(:,3), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('P2 (Operating Pressure)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
subplot(3,1,3)
plot(t14, x14(:,1), 'b-',  'LineWidth', 1.5), hold on
plot(t15, x15(:,1), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('L2 (Separator level)')
xlabel('time in s')
legend('10 % increase', '10 % decrease', 'Location', 'east')
sgtitle('Fig. 4: Disturbance case, +/- 10% in the cooling water flow rate, F200')
% FIGURE 5 — Scenario (d): +/- 10% step in T200 (cooling water inlet temp)
% A  step change of   +10 %  in the c.water temp rate 
u.T200 = u.T200 * 1.1; 
[t16,x16]= ode45(@evap_ode,tspan,x0,options,u);
% A  step change of  -10 %  in the c.water temp rate 
u.T200 = u.T200 * 0.9;
[t17,x17]= ode45(@evap_ode,tspan,x0,options,u);
figure(5)
subplot(3,1,1)
plot(t16, x16(:,2), 'b-',  'LineWidth', 1.5), hold on
plot(t17, x17(:,2), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('X2 (Product Composition)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
title('Disturbance case in cooling water inlet temp, T200')
subplot(3,1,2)
plot(t16, x16(:,3), 'b-',  'LineWidth', 1.5), hold on
plot(t17, x17(:,3), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('P2 (Operating Pressure)')
legend('10 % increase', '10 % decrease', 'Location', 'east')
subplot(3,1,3)
plot(t16, x16(:,1), 'b-',  'LineWidth', 1.5), hold on
plot(t17, x17(:,1), 'r--', 'LineWidth', 1.5), hold off
grid on
ylabel('L2 (Separator level)')
xlabel('time in s')
legend('10 % increase', '10 % decrease', 'Location', 'east')
sgtitle('Fig. 5: Disturbance case, +/- 10% in the cooling water inlet temp, T200')








