close all;

figure(1)
plot(Ps.t,Ps.q_ref(1,:),Ps.t,Ps.q(1,:),'r','LineWidth',2)
grid;
title('Unutrasnja koordinata q1-pozicija prvog zgloba');
xlabel('t[s]');
ylabel('stepeni [dg]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(2)
plot(Ps.t,Ps.q_ref(2,:),Ps.t,Ps.q(2,:),'r','LineWidth',2)
grid;
title('Unutrasnja koordinata q2-pozicija drugog zgloba');
xlabel('t[s]');
ylabel('stepeni [dg]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(3)
plot(Ps.t,Ps.dq_ref(1,:),Ps.t,Ps.dq(1,:),'r','LineWidth',2)
grid;
title('Unutrasnja koordinata dq1-brzina prvog zgloba');
xlabel('t[s]');
ylabel('stepeni/sekund [dg/s]');
legend('referentana vrijednost','ostvarena vrijednost');figure(4)
plot(Ps.t,Ps.dq_ref(2,:),Ps.t,Ps.dq(2,:),'r','LineWidth',2)
grid;
title('Unutrasnja koordinata dq2-brzina drugog zgloba');
xlabel('t[s]');
ylabel('stepeni/sekund [dg/s]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(5)
plot(Ps.t,Ps.ddq_ref(1,:),Ps.t,Ps.ddq(1,:),'r','LineWidth',2)
grid;
title('Unutrasnja koordinata ddq1-ubrzanje prvog zgloba');
xlabel('t[s]');
ylabel('stepeni/sekund^2 [rad/s^2]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(6)
plot(Ps.t,Ps.ddq_ref(2,:),Ps.t,Ps.ddq(2,:),'r','LineWidth',2)
grid;
title('Unutrasnja kordinata ddq2-ubrzanje drugog zgloba');
xlabel('t[s]');
ylabel('stepeni/sekund^2 [rad/s^2]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(7)
plot(Ps.t,Ps.X_ref(1,:),Ps.t,Ps.X(1,:),'r','LineWidth',2)
grid;
title('Spoljasnja koordinata x-pozicija na x osi');
xlabel('t[s]');
ylabel('pozicija [m]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(8)
plot(Ps.t,Ps.X_ref(2,:),Ps.t,Ps.X(2,:),'r','LineWidth',2)
grid;
title('Spoljasnja koordinata z-pozicija na z osi');
xlabel('t[s]');
ylabel('pozicija [m]');
legend('referentana vrijednost','ostvarena vrijednost');
figure(9)
plot(Ps.t,Ps.Tau(1,:),'LineWidth',2)
grid;
title('Ostvareni pogonski moment prvog zgloba');
xlabel('t[s]');
ylabel('moment [Nm]');
figure(10)
plot(Ps.t,Ps.Tau(2,:),'LineWidth',2)
grid;
title('Ostvareni pogonski moment drugog zgloba');
xlabel('t[s]');
ylabel('moment [Nm]');figure(11)
subplot(2,1,1)
plot(Ps.t,Ps.Tau_FF(1,:),'LineWidth',2)
grid;
title('feedforward upravljanje za prvi zglob');
xlabel('t[s]');
ylabel('Moment');
subplot(2,1,2)
plot(Ps.t,Ps.Tau_FF(2,:),'LineWidth',2)
grid;
title('feedforward upravljanje za drugi zglob');
xlabel('t[s]');
ylabel('Moment');
figure(12)
subplot(2,1,1)
plot(Ps.t,Ps.Tau_FB(1,:),'LineWidth',2)
grid;
title('feedback upravljanje za prvi zglob');
xlabel('t[s]');
ylabel('Moment');
subplot(2,1,2)
plot(Ps.t,Ps.Tau_FB(2,:),'LineWidth',2)
grid;
title('feedback upravljanje za drugi zglob');
xlabel('t[s]');
ylabel('Moment');
figure(14)
plot(Ps.X_ref(1,:),Ps.X_ref(2,:),Ps.X(1,:),Ps.X(2,:),'r','LineWidth',2)
grid;
title('Kretanje robota u X-Z ravni');
xlabel('X [m]');
ylabel('Z [m]');
legend('referentna vrijednost','ostvarena vrijednost');
figure(15)
plot(Ps.t,Ps.dX_ref(1,:),Ps.t,Ps.dX(1,:),'r','LineWidth',2)
grid;
title('Spoljasnja koordinata dx');
xlabel('t[s]');
ylabel('Brzina [m/s]');
legend('referentna vrijednost','ostvarena vrijednost');
figure(16)
plot(Ps.t,Ps.dX_ref(2,:),Ps.t,Ps.dX(2,:),'r','LineWidth',2)
grid;
title('Spoljasnja koordinata dz');
xlabel('t[s]');
ylabel('Brzina [m/s]');
legend('referentna vrijednost','ostvarena vrijednost');

