function [lhs, rhs] = static_resid(y, x, params)
T = NaN(0, 1);
lhs = NaN(1, 1);
rhs = NaN(1, 1);
lhs(1) = y(1);
rhs(1) = y(1)*params(1)+x(1);
end
