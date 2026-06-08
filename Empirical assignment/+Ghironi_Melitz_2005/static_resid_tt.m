function T = static_resid_tt(T, y, x, params)
% function T = static_resid_tt(T, y, x, params)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%
% Output:
%   T         [#temp variables by 1]  double   vector of temporary terms
%

assert(length(T) >= 34);

T(1) = 1/(params(1)-1);
T(2) = (params(2)/(params(2)-(params(1)-1)))^T(1);
T(3) = y(9)^(1-params(1));
T(4) = y(12)^(1-params(1));
T(5) = y(24)*T(4);
T(6) = y(10)^(1-params(1));
T(7) = y(11)^(1-params(1));
T(8) = y(23)*T(7);
T(9) = params(1)/(params(1)-1);
T(10) = 1/params(1);
T(11) = (params(1)-1)/(params(2)-(params(1)-1));
T(12) = (params(2)/(params(2)-(params(1)-1)))^(params(2)/(params(1)-1));
T(13) = y(29)^(-params(4));
T(14) = y(30)^(-params(4));
T(15) = y(35)^(1-params(1));
T(16) = (params(6)*y(1)/y(3))^(1-params(1));
T(17) = y(22)/(y(22)+y(23))*T(15)+y(23)/(y(22)+y(23))*T(16);
T(18) = y(24)/(y(21)+y(24));
T(19) = (params(6)*y(35)*y(2)/y(4))^(1-params(1));
T(20) = y(21)/(y(21)+y(24))+T(18)*T(19);
T(21) = T(17)/T(20);
T(22) = ((y(21)+y(24))/(y(22)+y(23)))^((-1)/(params(1)-1));
T(23) = params(11)*(y(7)/y(31))^params(1)*(1+T(11));
T(24) = y(33)^(-params(1));
T(25) = params(6)^(params(1)-1);
T(26) = T(9)^(params(1)-1);
T(27) = params(1)*T(23)*T(24)*T(25)*T(26);
T(28) = y(30)^(-1);
T(29) = T(27)*T(28);
T(30) = (1+T(11))*params(12)*(y(8)/y(32))^params(1);
T(31) = y(33)^params(1);
T(32) = T(26)*params(1)*T(25)*T(30)*T(31);
T(33) = y(29)^(-1);
T(34) = T(32)*T(33);

end
