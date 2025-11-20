function [H, C, G] = dinamikaHCG(q, dq)

    global m g l l1 l2

    q1=q(1); q2=q(2); dq1=dq(1); dq2=dq(2);
    lc = l/2; I = (1/12)*m*l^2;
    c2 = cos(q2); s2 = sin(q2);
    
    H11 = I + I + m*lc^2 + m*(l^2 + lc^2 + 2*l*lc*c2);
    H12 = I + m*(lc^2 + l*lc*c2);
    H21 = H12;
    
    H22 = I + m*lc^2;
    H = [H11 H12; H21 H22];
    
    h = m*l*lc*s2;  % = (m*l^2/2)*sin(q2)
    C = [ -h*dq2,         -h*(dq1+dq2);
           h*dq1,                   0   ];
    
    G1 = -(m*lc + m*l)*g*cos(q1) - m*lc*g*cos(q1+q2);
    G2 =  m*lc*g*cos(q1+q2);
    G  = [G1; G2];

end