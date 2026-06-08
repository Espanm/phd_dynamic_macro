function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = matlabos.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(8, 1);
    residual(1) = (y(9)) - (params(1)*y(17)+(params(5)+params(4))*(1-params(8))*(1-params(8)*params(1))/params(8)*y(10));
    residual(2) = (y(10)) - (y(18)-1/params(4)*(y(14)-y(17)-y(13)));
    residual(3) = (y(14)) - (y(9)*params(6)+y(10)*params(7)+y(16));
    residual(4) = (y(13)) - (y(15)*(1-params(2))*(1+params(5))/(params(5)+params(4))*(-params(4)));
    residual(5) = (y(10)) - (y(11)-(1+params(5))/(params(5)+params(4))*y(15));
    residual(6) = (y(12)) - (y(11)-y(10));
    residual(7) = (y(16)) - (params(3)*y(8)+x(2));
    residual(8) = (y(15)) - (params(2)*y(7)+x(1));
end
