function [J]= jakobijan(q, l1, l2)

q1 = q(1);
q2 = q(2);

J21 = -l1*sin(q1) - l2*sin(q1+q2);
J22 = -l2*sin(q1+q2);
J11 =  l1*cos(q1) + l2*cos(q1+q2);
J12 =  l2*cos(q1+q2);

J = [J11 J12;
     J21 J22];

end