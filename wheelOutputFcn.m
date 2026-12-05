function y = wheelOutputFcn(x, u)
r = 0.3;
v_safe = max(x(2), 0.5);
slip = (x(1)*r - x(2)) / v_safe;
y = slip;
end