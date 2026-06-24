function dxdt = evap_ode(t, x, u)
% Nonlinear evaporator ODE function
% States:       x(1)=L2, x(2)=X2, x(3)=P2
% Inputs u:     struct with F2, P100, F200, F1, X1, T1, T200
% Parameters
A1   = 20;    M  = 20;    C1   = 4;
Cp  = 0.07;  UA2 = 6.84;
ls  = 36.6;  lv = 38.5;
% Unpack states
L2  = x(1);
X2  = x(2);
P2  = x(3);
% Unpack inputs
if isstruct(u)
    % from MATLAB script
    F2   = u.F2;
    P100 = u.P100;
    F200 = u.F200;
    F1   = u.F1;
    X1   = u.X1;
    T1   = u.T1;
    T200 = u.T200;
    F3   = u.F3;
    F100 = u.F100;
    %F5   = u.F5;
else    
    F2   = u(1);
    P100 = u(2);
    F200 = u(3);
    F1   = u(4);
    X1   = u(5);
    T1   = u(6);
    T200 = u(7);
    F3   = u(8);
end
% Constitutive relations
T2   = 0.5616*P2 + 0.3126*X2 + 48.43;
T3   = 0.507*P2  + 55.0;
T100 = 0.1538*P100 + 90.0;
Q100 = 0.16*(F1+F3)*(T100 - T2); %UA1 = 0.16*(F1+F3)
F4   = (Q100 - F1*Cp*(T2 - T1)) / lv;
%F5 is calculated after Q200
F100   = Q100 / ls;
% Calculate additional terms for the ODEs
Q200 = (UA2 * (T3 - T200))/(1+(UA2)/(2*Cp*F200));
T201 = T200 + Q200/(F200*Cp);
F5   = Q200/lv;
% ODEs
%dxdt = zeros(3,1);
dxdt(1) = (F1 - F4 - F2) / A1;       % dL2/dt
dxdt(2) = (F1*X1 - F2*X2) / M;      % dX2/dt
dxdt(3) = (F4 - F5) / C1;             % dP2/dt
dxdt = dxdt';
end