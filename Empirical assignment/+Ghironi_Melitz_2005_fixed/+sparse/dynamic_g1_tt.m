function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = Ghironi_Melitz_2005_fixed.sparse.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 50
    T = [T; NaN(50 - size(T, 1), 1)];
end
T(37) = getPowerDeriv(params(6)*y(36)/y(38),1-params(1),1);
T(38) = getPowerDeriv(T(23),1/(1-params(1)),1);
T(39) = getPowerDeriv(params(6)*y(70)*y(37)/y(39),1-params(1),1);
T(40) = getPowerDeriv(y(42)/y(66),params(1),1);
T(41) = getPowerDeriv(T(31),T(1),1);
T(42) = getPowerDeriv(y(43)/y(67),params(1),1);
T(43) = getPowerDeriv(T(36),T(1),1);
T(44) = getPowerDeriv(y(44),1-params(1),1);
T(45) = getPowerDeriv(y(45),1-params(1),1);
T(46) = y(58)*getPowerDeriv(y(46),1-params(1),1);
T(47) = y(59)*getPowerDeriv(y(47),1-params(1),1);
T(48) = getPowerDeriv((y(56)+y(59))/(y(57)+y(58)),(-1)/(params(1)-1),1);
T(49) = getPowerDeriv(y(99)/y(64),(-params(4)),1);
T(50) = getPowerDeriv(y(100)/y(65),(-params(4)),1);
end
