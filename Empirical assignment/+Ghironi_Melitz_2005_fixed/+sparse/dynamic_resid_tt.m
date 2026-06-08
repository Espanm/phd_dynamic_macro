function [T_order, T] = dynamic_resid_tt(y, x, params, steady_state, T_order, T)
if T_order >= 0
    return
end
T_order = 0;
if size(T, 1) < 36
    T = [T; NaN(36 - size(T, 1), 1)];
end
T(1) = 1/(params(1)-1);
T(2) = (params(2)/(params(2)-(params(1)-1)))^T(1);
T(3) = y(44)^(1-params(1));
T(4) = y(47)^(1-params(1));
T(5) = y(59)*T(4);
T(6) = y(45)^(1-params(1));
T(7) = y(46)^(1-params(1));
T(8) = y(58)*T(7);
T(9) = params(1)/(params(1)-1);
T(10) = 1/params(1);
T(11) = (params(1)-1)/(params(2)-(params(1)-1));
T(12) = (params(2)/(params(2)-(params(1)-1)))^(params(2)/(params(1)-1));
T(13) = y(99)^(-params(4));
T(14) = y(100)^(-params(4));
T(15) = (y(99)/y(64))^(-params(4));
T(16) = (y(100)/y(65))^(-params(4));
T(17) = y(70)^(1-params(1));
T(18) = (params(6)*y(36)/y(38))^(1-params(1));
T(19) = y(57)/(y(57)+y(58))*T(17)+y(58)/(y(57)+y(58))*T(18);
T(20) = y(59)/(y(56)+y(59));
T(21) = (params(6)*y(70)*y(37)/y(39))^(1-params(1));
T(22) = y(56)/(y(56)+y(59))+T(20)*T(21);
T(23) = T(19)/T(22);
T(24) = ((y(56)+y(59))/(y(57)+y(58)))^((-1)/(params(1)-1));
T(25) = params(11)*(y(42)/y(66))^params(1)*(1+T(11));
T(26) = y(68)^(-params(1));
T(27) = params(6)^(params(1)-1);
T(28) = T(9)^(params(1)-1);
T(29) = params(1)*T(25)*T(26)*T(27)*T(28);
T(30) = y(65)^(-1);
T(31) = T(29)*T(30);
T(32) = (1+T(11))*params(12)*(y(43)/y(67))^params(1);
T(33) = y(68)^params(1);
T(34) = T(28)*params(1)*T(27)*T(32)*T(33);
T(35) = y(64)^(-1);
T(36) = T(34)*T(35);
end
