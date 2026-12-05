function xdot = wheelStateFcn(x, u)
% States: x(1) = omega_wheel (rad/s), x(2) = v_vehicle (m/s)
% Inputs: u(1) = torque (MV), u(2:5) = [B C D E] (measured disturbance)

r = 0.3;
Jw = 1.5;
m = 1200;
Fz = 2750;   % measured steady-state rear-wheel normal load (dry road)

B = u(2);
C = u(3);
D = u(4);
E = u(5);

v = x(2);
omega = x(1);
v_safe = max(v, 0.5);
slip = (omega * r - v) / v_safe;

mu = D * sin(C * atan(B*slip - E*(B*slip - atan(B*slip))));
Fx = mu * Fz;

omega_dot = (u(1) - Fx * r) / Jw;
v_dot = Fx / m;

xdot = [omega_dot; v_dot];
end