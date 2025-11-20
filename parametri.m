clear all; close all; clc

global m I l l1 l2 g Fint Tau

%% simulation parameters
t = 0;          % simulation time initialization
dt = 0.001;     % simulation step
T = 4;          % total simulation time
lengthT = T/dt; % number of simulation steps

tfint = 0:dt:T;                    
N = length(tfint);

Fx = zeros(1, N);
Fz = zeros(1, N);

for i = 1:N
    if tfint(i) >= 0.35*T && tfint(i) <= 0.4*T
        Fx(i) = -2;             
        Fz(i) = 0;              
    end
end
Fint = [Fx; Fz];

i = 1;           
g = 9.81;       

%% kinematics and dynamics parameters
l1 = 0.3;       % [m] length of the 1st link
l2 = 0.3;       % [m] length of the 2nd link
m1 = 2;         % [kg] mass of the 1st link
m2 = 2;         % [kg] mass of the 2nd link
I1 = 0.03;      % [kgm2] moment of inertia of the 1st link
I2 = 0.03;      % [kgm2] moment of inertia of the 2nd link
l = l1; m = m1; I = I1;

%% initial conditions
q = [45*pi/180; 45*pi/180]; % initial position
dq = [0; 0];                % initial velocity
ddq = [0; 0];               % initial acceleration