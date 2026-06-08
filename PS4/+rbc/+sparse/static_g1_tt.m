function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = rbc.sparse.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 6
    T = [T; NaN(6 - size(T, 1), 1)];
end
T(6) = getPowerDeriv(y(5),1-params(1),1);
end
