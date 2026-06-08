function T = dynamic_resid_tt(T, y, x, params, steady_state, it_)
% function T = dynamic_resid_tt(T, y, x, params, steady_state, it_)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double  vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double  vector of endogenous variables in the order stored
%                                                    in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double  matrix of exogenous variables (in declaration order)
%                                                    for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double  vector of steady state values
%   params        [M_.param_nbr by 1]        double  vector of parameter values in declaration order
%   it_           scalar                     double  time period for exogenous variables for which
%                                                    to evaluate the model
%
% Output:
%   T           [#temp variables by 1]       double  vector of temporary terms
%

assert(length(T) >= 36);

T(1) = 1/(params(1)-1);
T(2) = (params(2)/(params(2)-(params(1)-1)))^T(1);
T(3) = y(15)^(1-params(1));
T(4) = y(18)^(1-params(1));
T(5) = y(30)*T(4);
T(6) = y(16)^(1-params(1));
T(7) = y(17)^(1-params(1));
T(8) = y(29)*T(7);
T(9) = params(1)/(params(1)-1);
T(10) = 1/params(1);
T(11) = (params(1)-1)/(params(2)-(params(1)-1));
T(12) = (params(2)/(params(2)-(params(1)-1)))^(params(2)/(params(1)-1));
T(13) = y(46)^(-params(4));
T(14) = y(47)^(-params(4));
T(15) = (y(46)/y(35))^(-params(4));
T(16) = (y(47)/y(36))^(-params(4));
T(17) = y(41)^(1-params(1));
T(18) = (params(6)*y(7)/y(9))^(1-params(1));
T(19) = y(28)/(y(28)+y(29))*T(17)+y(29)/(y(28)+y(29))*T(18);
T(20) = y(30)/(y(27)+y(30));
T(21) = (params(6)*y(41)*y(8)/y(10))^(1-params(1));
T(22) = y(27)/(y(27)+y(30))+T(20)*T(21);
T(23) = T(19)/T(22);
T(24) = ((y(27)+y(30))/(y(28)+y(29)))^((-1)/(params(1)-1));
T(25) = params(11)*(y(13)/y(37))^params(1)*(1+T(11));
T(26) = y(39)^(-params(1));
T(27) = params(6)^(params(1)-1);
T(28) = T(9)^(params(1)-1);
T(29) = params(1)*T(25)*T(26)*T(27)*T(28);
T(30) = y(36)^(-1);
T(31) = T(29)*T(30);
T(32) = (1+T(11))*params(12)*(y(14)/y(38))^params(1);
T(33) = y(39)^params(1);
T(34) = T(28)*params(1)*T(27)*T(32)*T(33);
T(35) = y(35)^(-1);
T(36) = T(34)*T(35);

end
