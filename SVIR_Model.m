function dYdt = SVIR_Model(~, Y, params)
% Autonomous SVIR ODE system for bacterial meningitis vaccination dynamics.
% State vector Y = [S; V; I; R].

S = Y(1);
V = Y(2);
I = Y(3);
R = Y(4);

N = S + V + I + R;
if N <= 0
    dYdt = zeros(4, 1);
    return;
end

Lambda  = params.Lambda;
beta    = params.beta;
nu      = params.nu;
gamma   = params.gamma;
mu      = params.mu;
omega   = params.omega;
epsilon = params.epsilon;

forceOfInfection = beta * I / N;

dS = Lambda - forceOfInfection * S - nu * S + omega * V - mu * S;
dV = nu * S - epsilon * forceOfInfection * V - omega * V - mu * V;
dI = (forceOfInfection * S + epsilon * forceOfInfection * V) - (gamma + mu) * I;
dR = gamma * I - mu * R;

dYdt = [dS; dV; dI; dR];
end
