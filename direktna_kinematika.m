function [X,dX] = direktna_kinematika(q,dq,J)
    
global l1 l2
    q1 = q(1); q2 = q(2);
    
    z = l1*cos(q1) + l2*cos(q1+q2);
    x = l1*sin(q1) + l2*sin(q1+q2);
    X = [x; z];
    
    dX = J * dq;
    
end