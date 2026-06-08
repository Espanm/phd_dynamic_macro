function T = static_g1_tt(T, y, x, params)
% function T = static_g1_tt(T, y, x, params)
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

assert(length(T) >= 48);

T = Ghironi_Melitz_2005_fixed.static_resid_tt(T, y, x, params);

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
