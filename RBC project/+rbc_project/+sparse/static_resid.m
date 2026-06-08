function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(3, 1);
end
[T_order, T] = rbc_project.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(10, 1);
    residual(1) = (1/y(1)) - (1/y(1)*params(1)*(1+y(7)));
    residual(2) = (y(6)) - (y(1)*params(4)/(1-y(8))/(1-y(5)));
    residual(3) = (y(6)) - ((1-params(2))*y(4)/y(5));
    residual(4) = (y(7)) - (params(2)*y(4)/y(3)-params(3));
    residual(5) = (y(8)) - (y(10)/(y(6)*y(5)));
    residual(6) = (y(3)) - (y(3)*(1-params(3))+y(2));
    residual(7) = (y(4)) - (y(10)+y(1)+y(2));
    residual(8) = (y(4)) - (T(2)*T(3));
    residual(9) = (log(y(9))) - (log(y(9))*params(5)+x(1));
    residual(10) = (log(y(10))) - ((1-params(6))*log(params(9))+log(y(10))*params(6)+x(2));
end
