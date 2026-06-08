function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = nk_bayes.sparse.static_resid_tt(y, x, params, T_order, T);
residual = NaN(9, 1);
    residual(1) = (y(2)) - (y(2)*params(1)+(1-params(4))*(1-params(1)*params(4))/params(4)*(params(2)+params(3))*y(4));
    residual(2) = (y(4)) - (y(4)-1/params(2)*(y(3)-y(2)-y(5))+y(8));
    residual(3) = (y(5)) - (params(2)*(1+params(3))/(params(2)+params(3))*(params(8)-1)*y(7));
    residual(4) = (y(3)) - (y(3)*params(7)+(1-params(7))*(y(4)*params(5)+y(2)*params(6))+x(3));
    residual(5) = (y(6)) - ((1+params(3))/(params(2)+params(3))*y(7));
    residual(6) = (y(4)) - (y(1)-y(6));
    residual(7) = (y(7)) - (params(8)*y(7)+x(1));
    residual(8) = (y(8)) - (y(8)*params(9)+x(2));
    residual(9) = (y(9)) - (y(1)-y(7));
end
