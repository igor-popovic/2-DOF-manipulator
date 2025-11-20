clear all; close all; clc

global m I l l1 l2 I1 g Fint Tau m1 m2

%%
parametri;
I = I1;
l = l1;
m = m1;

%% Planiranje trajektorije
dt = 0.001;                
[t, q_ref, dq_ref, ddq_ref, qb, qc] = planiranje_trajektorije(dt);
lengthT = numel(t);       
T = t(end);              

%% controller
PD_parametri;
i=1;

%% Inicijalizacija
q  = q_ref(:,1);
dq = [0;0];
ddq = [0;0];

%% glavna petlja
while (t(i) < T - dt && i <= lengthT)
    t_i = t(i);  

    if (t_i >= 0.35*T && t_i <= 0.40*T)
        Fint = [-2; 0];
    else
        Fint = [0; 0];
    end

    J = jakobijan(q, l1, l2);
    J_ref = jakobijan(q_ref(:, i),  l1, l2);

    [X_ref, dX_ref] = direktna_kinematika(q_ref(:,i), dq_ref(:,i), J_ref);
    [X, dX] = direktna_kinematika(q, dq, J);

    [H, C, G] = dinamikaHCG(q, dq);

    H1 = 0.8*H; C1 = 0.8*C; G1 = 0.8*G;

    [Tau, Tau_FF, Tau_FB] = kontroler(q, q_ref(:,i), dq, dq_ref(:,i), ddq_ref(:,i), Kp, Kd, H1, C1, G1, i);

    Tau = Tau + J.' * Fint;

    Q_4 = [q; dq];
    options = odeset('RelTol',1e-6,'AbsTol',1e-8,'MaxOrder',3);
    [tout, Q_4_out] = ode45(@int_2DoF, [t_i, t_i+dt], Q_4, options);
    Q_4 = Q_4_out(end,:).';
    q   = Q_4(1:2);
    dq  = Q_4(3:4);

    ddq = H \ (Tau - C * dq - G);

    if mod(i, 30) == 0
        figure(1); clf;
        plot([0, l1*sin(q(1)), l1*sin(q(1))+l2*sin(q(1)+q(2))], ...
             [0, l1*cos(q(1)), l1*cos(q(1))+l2*cos(q(1)+q(2))], ...
             '--rs','LineWidth',2,'MarkerEdgeColor','k','MarkerFaceColor','g','MarkerSize',8);
        axis equal; axis([-2*l 2*l -2*l 2*l]);
        title('2-DOF robot');
        xlabel('x [m]'); ylabel('z [m]'); grid on;
        drawnow;
    end

    write_in_memory; 
    i = i + 1;
end

iscrtavanje;