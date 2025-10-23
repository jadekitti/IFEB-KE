clc
%Coefficient of drag n Eta
delta_t = 0.0001;
Eta_t = [];
delta_Cd = 0.0001;
rho = 1.20473; % kg/m^3
g = [0 ,-9.78]; % m/s^2
m = 0.1; %kg
area = 50.26548*10^(-4); % m^2
theta = pi/4;
for i = 1:5
    Eta = [];
    Cdrag = [];
    CD = 0;
    while CD < 2
            P = [0 0];
            V = i*[10 10]/sqrt(2);
            V_int = V;
            while P(2) >= 0
                A = -0.5*rho*V*norm(V)*CD*area/m + g;
                V = V + A*delta_t;
                P = P + V*delta_t;
            end
            V_term = V;
            eta = (norm(V_term))^2/norm(V_int)^2;
            Eta = [Eta eta];
            Cdrag = [Cdrag CD];
            CD = CD + delta_Cd;
    end
    figure(2)
    plot(Cdrag, Eta, '.-');
    hold on;
end
legend('10', '20', '30', '40', '50');
xlabel('C_drag');
ylabel('Eta');
title(sprintf('Eta-C_drag (launch %.1f m/s)', norm(V_int)));
xlim([0 2]);
ylim([0 1.1]);
%legend('Real', 'Theory');