function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 6
    T = [T; NaN(6 - size(T, 1), 1)];
end
T(1) = exp(y(12))*y(4)^params(1);
T(2) = y(11)^(1-params(1));
T(3) = params(2)*1/y(14);
T(4) = params(1)*exp(y(18))*y(10)^(params(1)-1);
T(5) = y(17)^(1-params(1));
T(6) = 1+T(4)*T(5)-params(3);
end
