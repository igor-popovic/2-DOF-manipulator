function dydt_Q_4 = int_2DoF(t, Q_4)

    % Q4 = [q,dq]
    % Q_4(1) = q(1)
    % Q_4(2) = q(2)
    % Q_4(3) = dq(1)
    % Q_4(4) = dq(2)

    global Tau
        
    %[J A] = matrix_kin([Q_4(1); Q_4(2)], [Q_4(3); Q_4(4)]);
    
    global Fint
    global l
    q  = Q_4(1:2); 
    J = jakobijan(q, l, l);     
    
    [H, C, G] = dinamikaHCG([Q_4(1); Q_4(2)], [Q_4(3); Q_4(4)]);

    %dydtQ_2 = H\(Tau + J'*Fint - C*[Q_4(3);Q_4(4)]-G);
    dydtQ_2 = H\(Tau - C*[Q_4(3);Q_4(4)]-G);
   
    dydt_Q_4(1:2) = Q_4(3:4);
    dydt_Q_4(3:4) = dydtQ_2;
    dydt_Q_4 = dydt_Q_4';
end