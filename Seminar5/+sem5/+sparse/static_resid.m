function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = sem5.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(11, 1);
    residual(1) = (y(2)) - (y(1)*y(8));
    residual(2) = (y(2)) - (y(3)+params(22)*y(7));
    residual(3) = (y(4)) - (params(1));
    residual(4) = (params(22)/y(10)) - (y(1)-y(5)+params(22)*y(4)*(1-params(3))/y(10));
    residual(5) = (y(5)) - ((1-params(6))*params(23)+params(6)*(y(1)+params(22)*y(4)*(1-params(3))*y(11)));
    residual(6) = (y(8)) - (y(8)*(1-params(3))+y(9)*(1-y(8)*(1-params(3))));
    residual(7) = (y(6)) - (1-y(8));
    residual(8) = (y(11)) - (y(7)/y(6));
    residual(9) = (log(y(1))) - (log(y(1))*params(2)+x(1));
    residual(10) = (y(9)) - (params(5)*y(11)^(1-params(4)));
    residual(11) = (y(10)) - (params(5)*y(11)^(-params(4)));
end
