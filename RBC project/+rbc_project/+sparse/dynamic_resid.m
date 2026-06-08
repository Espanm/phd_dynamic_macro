function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(3, 1);
end
[T_order, T] = rbc_project.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(10, 1);
    residual(1) = (1/y(11)) - (params(1)*1/y(21)*(1+y(27)));
    residual(2) = (y(16)) - (y(11)*params(4)/(1-y(18))/(1-y(15)));
    residual(3) = (y(16)) - ((1-params(2))*y(14)/y(15));
    residual(4) = (y(17)) - (params(2)*y(14)/y(3)-params(3));
    residual(5) = (y(18)) - (y(20)/(y(16)*y(15)));
    residual(6) = (y(13)) - (y(3)*(1-params(3))+y(12));
    residual(7) = (y(14)) - (y(20)+y(11)+y(12));
    residual(8) = (y(14)) - (T(2)*T(3));
    residual(9) = (log(y(19))) - (params(5)*log(y(9))+x(1));
    residual(10) = (log(y(20))) - ((1-params(6))*log(params(9))+params(6)*log(y(10))+x(2));
end
