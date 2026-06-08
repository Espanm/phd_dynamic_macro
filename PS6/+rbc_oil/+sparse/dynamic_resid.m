function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(4, 1);
end
[T_order, T] = rbc_oil.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(10, 1);
    residual(1) = (y(11)) - (y(12)+y(13)+y(19)*y(18));
    residual(2) = (y(11)) - (T(2)*T(3)*T(4));
    residual(3) = (y(14)) - (y(13)+y(4)*(1-params(2)));
    residual(4) = (1/y(12)) - (params(1)*1/y(22)*(1+y(27)));
    residual(5) = (y(16)) - (y(12)*params(5)/(1-y(15)));
    residual(6) = (y(16)) - (y(11)*params(4)/y(15));
    residual(7) = (params(2)+y(17)) - (y(11)*params(3)/y(4));
    residual(8) = (y(19)) - (y(11)*(1-params(3)-params(4))/y(18));
    residual(9) = (log(y(20))) - (params(6)*log(y(10))+params(7)*x(1));
    residual(10) = (log(y(19))) - (params(8)*log(y(9))+params(9)*x(2));
end
