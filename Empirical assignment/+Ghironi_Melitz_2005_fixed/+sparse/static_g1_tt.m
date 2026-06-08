function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = Ghironi_Melitz_2005_fixed.sparse.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 48
    T = [T; NaN(48 - size(T, 1), 1)];
end
T(35) = getPowerDeriv(params(6)*y(1)/y(3),1-params(1),1);
T(36) = getPowerDeriv(T(21),1/(1-params(1)),1);
T(37) = getPowerDeriv(params(6)*y(35)*y(2)/y(4),1-params(1),1);
T(38) = getPowerDeriv(y(7)/y(31),params(1),1);
T(39) = getPowerDeriv(T(29),T(1),1);
T(40) = getPowerDeriv(y(8)/y(32),params(1),1);
T(41) = getPowerDeriv(T(34),T(1),1);
T(42) = getPowerDeriv(y(9),1-params(1),1);
T(43) = getPowerDeriv(y(10),1-params(1),1);
T(44) = y(23)*getPowerDeriv(y(11),1-params(1),1);
T(45) = y(24)*getPowerDeriv(y(12),1-params(1),1);
T(46) = getPowerDeriv((y(21)+y(24))/(y(22)+y(23)),(-1)/(params(1)-1),1);
T(47) = getPowerDeriv(y(29),(-params(4)),1);
T(48) = getPowerDeriv(y(30),(-params(4)),1);
end
