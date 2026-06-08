function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(2, 1);
end
[T_order, T] = PS9.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(12, 1);
    residual(1) = (y(14)) - (params(1)*y(26)+T(1)*(params(3)+params(4))*y(17)+T(1)*(y(23)-params(3)*y(13)-params(4)*y(22)));
    residual(2) = (y(15)) - (params(1)*y(27)-(y(23)-params(3)*y(13)-params(4)*y(22))*T(2)+y(24));
    residual(3) = (y(17)) - (y(29)-1/params(3)*(y(16)-y(26)-y(18))+y(21));
    residual(4) = (y(18)) - (params(3)*(1+params(4))/(params(3)+params(4))*(params(10)-1)*y(20));
    residual(5) = (y(16)) - (params(9)*y(4)+(1-params(9))*(y(17)*params(7)+y(14)*params(8))+x(3));
    residual(6) = (y(19)) - ((1+params(4))/(params(3)+params(4))*y(20));
    residual(7) = (y(17)) - (y(13)-y(19));
    residual(8) = (y(20)) - (params(10)*y(8)+x(1));
    residual(9) = (y(21)) - (params(11)*y(9)+x(2));
    residual(10) = (y(23)) - (y(15)+y(11)-y(14));
    residual(11) = (y(24)) - (params(12)*y(12)+x(4));
    residual(12) = (y(13)) - (y(22)+y(20));
end
