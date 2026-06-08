function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = sem5.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(11, 1);
    residual(1) = (y(13)) - (y(12)*y(19));
    residual(2) = (y(13)) - (y(14)+params(22)*y(18));
    residual(3) = (y(15)) - (params(1)*y(14)/y(25));
    residual(4) = (params(22)/y(21)) - (y(12)-y(16)+params(22)*(1-params(3))*y(26)/y(32));
    residual(5) = (y(16)) - ((1-params(6))*params(23)+params(6)*(y(12)+params(22)*(1-params(3))*y(26)*y(33)));
    residual(6) = (y(19)) - ((1-params(3))*y(8)+y(9)*(1-(1-params(3))*y(8)));
    residual(7) = (y(17)) - (1-y(19));
    residual(8) = (y(22)) - (y(18)/y(17));
    residual(9) = (log(y(12))) - (params(2)*log(y(1))+x(1));
    residual(10) = (y(20)) - (params(5)*y(22)^(1-params(4)));
    residual(11) = (y(21)) - (params(5)*y(22)^(-params(4)));
end
