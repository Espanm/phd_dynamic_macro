function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = test.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(1, 1);
    residual(1) = (y(2)) - (params(1)*y(1)+x(1));
end
