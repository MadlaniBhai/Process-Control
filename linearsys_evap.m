
%% *Part-III Numerical linearization of the Simulink model* 

% 1) Use the " *Model Linearizer* " App in Simulink 
% 2) Obtain the Linearized system by considering all inputs and outputs 
% 3) Get the state space linear model in MATLAB Workspace
% 4) Find the eigenvalues and comment on the stability
% 5) Find the corresponding transfer function matrix model Gs.
% 6) Plot step response of the Gs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


load linsys1_ws.mat

% Get A, B, C, D matrices 

[A,B,C,D] = ssdata(linsys1)


% Eigenvalues

sys_eig = eig(A)

% Comment on the stability of the system .
% ?????

% Obtain transfer function  from state space 

sys = ss(A,B,C,D);

Gs = tf(sys)

% Plot step responses of Gs transfer function matrix


figure(6)
step(linsys1);



%he linearized system has one zero eigenvalue corresponding to the liquid level L2,
% which exhibits integrating behavior. 
% This is physically consistent with the mass balance equation dL2/dt = (F1 - F2 - F4)/A, 
% where no self-regulating mechanism exists in open loop. 
% The RGA analysis was performed on this basis to determine the optimal input-output pairing for decentralized control."

% Comment on the stability of the system .


% Seady state gain matrix :
G0 = -C*inv(A)*B +D


% RGA matrix  :
RGA0 = G0.*(inv(G0)')
% G0 is not inversible so, we added pseudoinverses,
G0_p = -C*pinv(A)*B +D
% same like RGA matrix
RGA_0 = G0_p.*(pinv(G0_p)')
% remarks: RGA is not getting satisfied 


%2.case: close 1st loop
load linsys2_ws.mat

% Get A, B, C, D matrices 

[A,B,C,D] = ssdata(linsys2x2)


% Eigenvalues

sys_eig = eig(A)

% Comment on the stability of the system .
% ?????

% Obtain transfer function  from state space 

sys = ss(A,B,C,D);

Gs = tf(sys)

% Plot step responses of Gs transfer function matrix


figure(7)
step(linsys2x2)



%he linearized system has one zero eigenvalue corresponding to the liquid level L2,
% which exhibits integrating behavior. 
% This is physically consistent with the mass balance equation dL2/dt = (F1 - F2 - F4)/A, 
% where no self-regulating mechanism exists in open loop. 
% The RGA analysis was performed on this basis to determine the optimal input-output pairing for decentralized control."

% Comment on the stability of the system .


% Seady state gain matrix :
G0 = -C*inv(A)*B +D


% RGA matrix  :
RGA = G0.*(inv(G0)')
% Niderlinski Index :
NI = det(G0)/(G0(1,1)*G0(2,2))
% pairing is satisfied 