function T = dynamic_g1_tt(T, y, x, params, steady_state, it_)
% function T = dynamic_g1_tt(T, y, x, params, steady_state, it_)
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

assert(length(T) >= 50);

T = Ghironi_Melitz_2005_fixed.dynamic_resid_tt(T, y, x, params, steady_state, it_);

T(37) = getPowerDeriv(params(6)*y(7)/y(9),1-params(1),1);
T(38) = getPowerDeriv(T(23),1/(1-params(1)),1);
T(39) = getPowerDeriv(params(6)*y(41)*y(8)/y(10),1-params(1),1);
T(40) = getPowerDeriv(y(13)/y(37),params(1),1);
T(41) = getPowerDeriv(T(31),T(1),1);
T(42) = getPowerDeriv(y(14)/y(38),params(1),1);
T(43) = getPowerDeriv(T(36),T(1),1);
T(44) = getPowerDeriv(y(15),1-params(1),1);
T(45) = getPowerDeriv(y(16),1-params(1),1);
T(46) = y(29)*getPowerDeriv(y(17),1-params(1),1);
T(47) = y(30)*getPowerDeriv(y(18),1-params(1),1);
T(48) = getPowerDeriv((y(27)+y(30))/(y(28)+y(29)),(-1)/(params(1)-1),1);
T(49) = getPowerDeriv(y(46)/y(35),(-params(4)),1);
T(50) = getPowerDeriv(y(47)/y(36),(-params(4)),1);

end
