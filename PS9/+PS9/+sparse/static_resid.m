function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(2, 1);
end
[T_order, T] = PS9.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(12, 1);
    residual(1) = (y(2)) - (y(2)*params(1)+T(1)*(params(3)+params(4))*y(5)+T(1)*(y(11)-params(3)*y(1)-params(4)*y(10)));
    residual(2) = (y(3)) - (params(1)*y(3)-(y(11)-params(3)*y(1)-params(4)*y(10))*T(2)+y(12));
    residual(3) = (y(5)) - (y(5)-1/params(3)*(y(4)-y(2)-y(6))+y(9));
    residual(4) = (y(6)) - (params(3)*(1+params(4))/(params(3)+params(4))*(params(10)-1)*y(8));
    residual(5) = (y(4)) - (y(4)*params(9)+(1-params(9))*(y(5)*params(7)+y(2)*params(8))+x(3));
    residual(6) = (y(7)) - ((1+params(4))/(params(3)+params(4))*y(8));
    residual(7) = (y(5)) - (y(1)-y(7));
    residual(8) = (y(8)) - (params(10)*y(8)+x(1));
    residual(9) = (y(9)) - (y(9)*params(11)+x(2));
    residual(10) = (y(11)) - (y(11)+y(3)-y(2));
    residual(11) = (y(12)) - (y(12)*params(12)+x(4));
    residual(12) = (y(1)) - (y(10)+y(8));
end
