function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = basic_nk_dsge_beginning.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(8, 1);
    residual(1) = (y(1)) - (params(1)*y(1)+(params(5)+params(4))*(1-params(8))*(1-params(8)*params(1))/params(8)*y(2));
    residual(2) = (y(2)) - (y(2)-1/params(4)*(y(6)-y(1)-y(5)));
    residual(3) = (y(5)) - (params(9)-y(7)*(1+params(5))/(params(5)+params(4))*params(4)*(1-params(2)));
    residual(4) = (y(6)) - (params(9)+y(1)*params(6)+y(2)*params(7)+y(8));
    residual(5) = (y(7)) - (y(7)*params(2)+x(1));
    residual(6) = (y(8)) - (y(8)*params(3)+x(2));
    residual(7) = (y(4)) - ((1+params(5))/(params(5)+params(4))*y(7));
    residual(8) = (y(3)) - (y(2)+y(4));
end
