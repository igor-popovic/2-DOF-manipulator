function [t_full, q_ref, dq_ref, ddq_ref, qb, qc] = planiranje_trajektorije(dt)
    
    T      = 4;          
    Tf_AB  = 0.5*T;      
    Tf_BC  = 0.5*T;      
    
    t_AB   = 0:dt:Tf_AB;  
    Nab = numel(t_AB);
    t_BC   = dt:dt:Tf_BC;     
    Nbc = numel(t_BC);  
    t_full = [t_AB, Tf_AB + t_BC];      
    
    l = 0.3;
    qa = deg2rad([45; 45]);
    
    xb=0.3; zb=0;
    c2b = (zb^2 + xb^2 - 2*l^2) / (2*l^2);
    c2b = max(min(c2b, 1), -1);         
    s2b = sqrt(max(0, 1 - c2b^2));
    q2b = atan2(s2b, c2b);
    k1  = l*(1 + c2b); k2 = l*s2b;
    q1b = atan2(xb, zb) - atan2(k2, k1);
    qb  = [q1b; q2b];
    
    xc=0.3*sqrt(3); zc=0;
    c2c = (zc^2 + xc^2 - 2*l^2) / (2*l^2);
    c2c = max(min(c2c, 1), -1);                 
    s2c = sqrt(max(0, 1 - c2c^2));
    q2c = atan2(s2c, c2c);
    k3  = l*(1 + c2c); k4 = l*s2c;
    q1c = atan2(xc, zc) - atan2(k4, k3);
    qc  = [q1c; q2c];
    
    q_ref   = zeros(2, Nab + Nbc);
    dq_ref  = zeros(2, Nab + Nbc);
    ddq_ref = zeros(2, Nab + Nbc);
    
    for i = 1:2
        a0 = qa(i);
        a1 = 0;
        a2 = 3*(qb(i) - qa(i)) / Tf_AB^2;
        a3 = -2*(qb(i) - qa(i)) / Tf_AB^3;
    
        t = t_AB;
        q_ref(i,1:Nab) = a0 + a1*t + a2*t.^2 + a3*t.^3;
        dq_ref(i,1:Nab)  = a1 + 2*a2*t + 3*a3*t.^2;
        ddq_ref(i,1:Nab) = 2*a2 + 6*a3*t;
    end
    

    q_ref(:, Nab) = qb;                 
    q_ref(:, Nab+1:end) = repmat(qc, 1, Nbc); 
    dq_ref(:, Nab+1:end) = 0;                  
    ddq_ref(:, Nab+1:end) = 0;                  
end

%qb = inverzna_kinematika(xb,zb,l);