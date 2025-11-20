function [Tau, Tau_FF, Tau_FB] = kontroler(q, q_ref, dq, dq_ref, ddq_ref, Kp, Kd, H, C, G, i)
    
    Tau_FF = H*ddq_ref+C*dq_ref+G;
    Tau_FB = [0;0];

    for j=1:2
        Tau_FB(j) = Kp(j)*(q_ref(j)-q(j)) + Kd(j)*(dq_ref(j)-dq(j));
    end

    Tau = Tau_FF + Tau_FB;

end

