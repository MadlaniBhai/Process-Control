%% Exercise-3     RGA  Anlaysis
% Task :  Do the RGA analysis and make your conclusions.
% Given :  A Nonlinear Simulink model 
% 
% Steps: 
%% 
% 1 Use the " *Model Linearizer* " App to carry out the linearization for only  
% those "required inputs and outputs"  of the Simulink model.
% 2. Get the state space linear model .
% 3. Compute the steady state gain matrix . 
% 4. Compute the RGA matrix .
% 5. Discuss  the resulting RGA  and make your conclusions.


%he linearized system has one zero eigenvalue corresponding to the liquid level L2,
% which exhibits integrating behavior. 
% This is physically consistent with the mass balance equation dL2/dt = (F1 - F2 - F4)/A, 
% where no self-regulating mechanism exists in open loop. 
% The RGA analysis was performed on this basis to determine the optimal input-output pairing for decentralized control."

% Get A, B, C, D matrices 
load linsys3X3.mat
[A,B,C,D] = ssdata(linsys3X3)


% Eigenvalues

sys_eig = eig(A)

% Comment on the stability of the system .
% ?????

% Obtain transfer function  from state space 

sys = ss(A,B,C,D);

Gs_22 = tf(sys)

% Plot step responses of Gs transfer function matrix


figure(6)
step(linsys3X3) 
% Seady state gain matrix :
 G0 = -C*inv(A)*B +D

% RGA matrix  :
 RGA0 = G0.*(inv(G0)')
