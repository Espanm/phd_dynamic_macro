function [lhs, rhs] = dynamic_resid(y, x, params, steady_state)
T = NaN(0, 1);
lhs = NaN(1, 1);
rhs = NaN(1, 1);
lhs(1) = y(2);
rhs(1) = params(1)*y(1)+x(1);
end
