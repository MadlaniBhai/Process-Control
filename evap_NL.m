function evap_NL(block)
setup(block);
end

function setup(block)
% Number of input and output ports
block.NumInputPorts  = 1;
block.NumOutputPorts = 1;

% Setup port properties to be inherited or dynamic
block.SetPreCompInpPortInfoToDynamic;
block.SetPreCompOutPortInfoToDynamic;

% Define input port
block.InputPort(1).Dimensions        = 8;     
block.InputPort(1).DatatypeID        = 0;     % double
block.InputPort(1).Complexity        = 'Real';
block.InputPort(1).DirectFeedthrough = true;

% Define output port
block.OutputPort(1).Dimensions       = 3;     % 
block.OutputPort(1).DatatypeID       = 0;     % double
block.OutputPort(1).Complexity       = 'Real';

% Continuous states
block.NumContStates = 3

% Continuous sample time
block.SampleTimes = [0 0];

% Block methods
block.RegBlockMethod('InitializeConditions', @InitializeConditions);
block.RegBlockMethod('Outputs',              @Outputs);
block.RegBlockMethod('Derivatives',          @Derivatives);
end

function InitializeConditions(block)
% Load initial state values from file
load('new_intss','xss');
block.ContStates.Data = xss;
end


function Outputs(block)
% Output the current states
block.OutputPort(1).Data = block.ContStates.Data;
end

function Derivatives(block)
% Evaluate state derivatives
t = block.CurrentTime;
x = block.ContStates.Data;
u = block.InputPort(1).Data;

xdot = evap_ode(t,x,u);
block.Derivatives.Data = xdot;
end

