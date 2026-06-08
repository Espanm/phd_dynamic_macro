function residual = static_resid(T, y, x, params, T_flag)
% function residual = static_resid(T, y, x, params, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%                                              to evaluate the model
%   T_flag    boolean                 boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   residual
%

if T_flag
    T = Ghironi_Melitz_2005_fixed.static_resid_tt(T, y, x, params);
end
residual = zeros(35, 1);
    residual(1) = (1) - (y(21)*T(3)+T(5));
    residual(2) = (1) - (y(22)*T(6)+T(8));
    residual(3) = (y(9)) - (T(9)*y(7)/(y(31)*y(1)));
    residual(4) = (y(10)) - (T(9)*y(8)/(y(32)*y(2)));
    residual(5) = (y(11)) - (T(9)*params(6)*y(7)/(y(31)*y(3))/y(33));
    residual(6) = (y(12)) - (y(33)*T(9)*params(6)*y(8)/(y(32)*y(4)));
    residual(7) = (y(13)) - (y(15)+y(23)/y(21)*y(17));
    residual(8) = (y(14)) - (y(16)+y(24)/y(22)*y(18));
    residual(9) = (y(15)) - (T(3)*T(10)*y(29));
    residual(10) = (y(16)) - (T(6)*T(10)*y(30));
    residual(11) = (y(27)) - (y(7)*params(9)/y(31));
    residual(12) = (y(28)) - (y(8)*params(10)/y(32));
    residual(13) = (y(17)) - (y(7)*params(11)/y(31)*T(11));
    residual(14) = (y(18)) - (T(11)*y(8)*params(12)/y(32));
    residual(15) = (y(23)/y(21)) - ((params(7)/y(3))^params(2)*T(12));
    residual(16) = (y(24)/y(22)) - (T(12)*(params(8)/y(4))^params(2));
    residual(17) = (y(21)) - ((1-params(3))*(y(21)+y(19)));
    residual(18) = (y(22)) - ((1-params(3))*(y(22)+y(20)));
    residual(19) = (T(13)) - (T(13)*params(5)*(1+y(25)));
    residual(20) = (T(14)) - (T(14)*params(5)*(1+y(26)));
    residual(21) = (y(27)) - ((1-params(3))*params(5)*(y(13)+y(27)));
    residual(22) = (y(28)) - ((1-params(3))*params(5)*(y(14)+y(28)));
    residual(23) = (y(29)) - (y(7)*params(13)+y(21)*y(13)-y(27)*y(19));
    residual(24) = (y(30)) - (y(8)*params(14)+y(22)*y(14)-y(28)*y(20));
    residual(25) = (y(33)) - (T(5)*y(29)/(T(8)*y(30)));
    residual(26) = (y(34)) - (T(21)^(1/(1-params(1))));
    residual(27) = (y(34)) - (y(33)*T(22));
    residual(28) = (y(31)) - ((1-params(15))*1.0+y(31)*params(15)+x(1));
    residual(29) = (y(32)) - (1.0*(1-params(16))+y(32)*params(16)+x(2));
    residual(30) = (y(1)) - (T(2)*params(7));
    residual(31) = (y(2)) - (T(2)*params(8));
    residual(32) = (y(3)) - (T(29)^T(1));
    residual(33) = (y(4)) - (T(34)^T(1));
    residual(34) = (y(5)) - (y(3)/T(2));
    residual(35) = (y(6)) - (y(4)/T(2));

end
