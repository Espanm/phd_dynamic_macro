function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = nk_bayes.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(9, 1);
    residual(1) = (y(11)) - (params(1)*y(20)+(1-params(4))*(1-params(1)*params(4))/params(4)*(params(2)+params(3))*y(13));
    residual(2) = (y(13)) - (y(22)-1/params(2)*(y(12)-y(20)-y(14))+y(17));
    residual(3) = (y(14)) - (params(2)*(1+params(3))/(params(2)+params(3))*(params(8)-1)*y(16));
    residual(4) = (y(12)) - (params(7)*y(3)+(1-params(7))*(y(13)*params(5)+y(11)*params(6))+x(3));
    residual(5) = (y(15)) - ((1+params(3))/(params(2)+params(3))*y(16));
    residual(6) = (y(13)) - (y(10)-y(15));
    residual(7) = (y(16)) - (params(8)*y(7)+x(1));
    residual(8) = (y(17)) - (params(9)*y(8)+x(2));
    residual(9) = (y(18)) - (y(10)-y(16));
end
