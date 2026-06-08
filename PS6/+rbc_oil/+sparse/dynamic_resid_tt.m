function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 4
    T = [T; NaN(4 - size(T, 1), 1)];
end
T(1) = y(4)^params(3);
T(2) = y(20)*T(1);
T(3) = y(15)^params(4);
T(4) = y(18)^(1-params(3)-params(4));
end
