function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(6, 1);
end
[T_order, T] = rbc.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(6, 1);
    residual(1) = (y(7)) - (y(8)+y(9));
    residual(2) = (y(7)) - (T(1)*T(2));
    residual(3) = (y(10)) - (y(9)+y(4)*(1-params(3)));
    residual(4) = (1/y(8)) - (T(3)*T(6));
    residual(5) = (y(8)*params(6)/(1-y(11))) - (y(7)*(1-params(1))/y(11));
    residual(6) = (y(12)) - (params(4)*y(6)+params(5)*x(1));
end
