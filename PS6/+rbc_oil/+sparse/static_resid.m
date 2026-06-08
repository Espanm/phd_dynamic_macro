function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(4, 1);
end
[T_order, T] = rbc_oil.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(10, 1);
    residual(1) = (y(1)) - (y(2)+y(3)+y(9)*y(8));
    residual(2) = (y(1)) - (T(2)*T(3)*T(4));
    residual(3) = (y(4)) - (y(3)+y(4)*(1-params(2)));
    residual(4) = (1/y(2)) - (1/y(2)*params(1)*(1+y(7)));
    residual(5) = (y(6)) - (y(2)*params(5)/(1-y(5)));
    residual(6) = (y(6)) - (y(1)*params(4)/y(5));
    residual(7) = (params(2)+y(7)) - (y(1)*params(3)/y(4));
    residual(8) = (y(9)) - (y(1)*(1-params(3)-params(4))/y(8));
    residual(9) = (log(y(10))) - (log(y(10))*params(6)+params(7)*x(1));
    residual(10) = (log(y(9))) - (log(y(9))*params(8)+params(9)*x(2));
end
