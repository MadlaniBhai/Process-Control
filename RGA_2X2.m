load linsys2X2.mat
[A,B,C,D] = ssdata(linsys2X2)


% Eigenvalues

sys_eig = eig(A)

% Comment on the stability of the system .
% ?????

% Obtain transfer function  from state space 

sys = ss(A,B,C,D);

Gs_22 = tf(sys)

% Plot step responses of Gs transfer function matrix


figure(7)
step(linsys2X2) 
% Seady state gain matrix :
G0_22 = -C*inv(A)*B +D

% RGA matrix  :
RGA0_22 = G0_22.*(inv(G0_22)')
