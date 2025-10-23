clc
m = 0.1; % kg
rho = 1.20473; % kg/m^3
area = 50.26548*10^(-4); % m^2
Cd = 0.4;
u = 40; % m/s %%%%%%%%%%%%%%%%%%%%%%%
theta = pi/4; % radian
g = [0, -9.78]; % m/s^2

%path drawing
uwu = 40; % m/s %%%%%%%%%%%%%%%%%%%%%%%
v = [uwu, uwu]/sqrt(2);
v_int = v;
v_p = v;
t = 0;
t_p = 0;
delta_t = 0.0001;
p = [0, 0];
p_p = [0, 0];
position_y = [];
position_x = [];
position_y_p = [];
position_x_p = [];
time = [];
time_p = [];

while p(2) >= 0
    a = -0.5*rho*v*norm(v)*Cd*area/m + g;
    v = v + a*delta_t;
    p = p + v*delta_t;
    t = t+delta_t;
    position_y = [position_y p(2)];
    position_x = [position_x p(1)];
    time = [time t];

end
while p_p(2) >= 0
    a_p = g;
    v_p = v_p + a_p*delta_t;
    p_p = p_p +v_p*delta_t;
    position_y_p = [position_y_p p_p(2)];
    position_x_p = [position_x_p p_p(1)];
    time_p = [time_p t_p];
end

%Energy loss
eta = norm(v)^2/norm(v_int)^2;
fprintf('Eta is %.4f\n', eta);

%x terminal
x = 2*(m/(rho*area*Cd))*log(1+u*cos(theta)*sqrt(rho*area*Cd/(2*m*-g(2)))*(acosh(sqrt(rho*Cd*area*u^2*sin(theta)^2/(2*m*-g(2))+1))+atan(u*sin(theta)/sqrt(2*m*-g(2)/(rho*Cd*area)))));
fprintf('x_terminal is %.4f m but exact value is %.4f m\n', x, p(1));

figure(1)
plot(position_x,position_y,'b.-');
hold on;
plot(position_x_p,position_y_p,'g.-');
title(sprintf('Height-Time (launch %.1f m/s)', v_int));
xlabel('Time (s)');
ylabel('Height (m)');
yline(0,'r');
xline(x,'w','LineWidth', 3);
legend('With C_D', 'No C_D', 'Ground level');