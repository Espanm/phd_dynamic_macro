function residual = dynamic_resid(T, y, x, params, steady_state, it_, T_flag)
% function residual = dynamic_resid(T, y, x, params, steady_state, it_, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double   vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double   vector of endogenous variables in the order stored
%                                                     in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double   matrix of exogenous variables (in declaration order)
%                                                     for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double   vector of steady state values
%   params        [M_.param_nbr by 1]        double   vector of parameter values in declaration order
%   it_           scalar                     double   time period for exogenous variables for which
%                                                     to evaluate the model
%   T_flag        boolean                    boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   residual
%

if T_flag
    T = Ghironi_Melitz_2005_fixed.dynamic_resid_tt(T, y, x, params, steady_state, it_);
end
residual = zeros(35, 1);
    residual(1) = (1) - (y(27)*T(3)+T(5));
    residual(2) = (1) - (y(28)*T(6)+T(8));
    residual(3) = (y(15)) - (T(9)*y(13)/(y(37)*y(7)));
    residual(4) = (y(16)) - (T(9)*y(14)/(y(38)*y(8)));
    residual(5) = (y(17)) - (T(9)*params(6)*y(13)/(y(37)*y(9))/y(39));
    residual(6) = (y(18)) - (y(39)*T(9)*params(6)*y(14)/(y(38)*y(10)));
    residual(7) = (y(19)) - (y(21)+y(29)/y(27)*y(23));
    residual(8) = (y(20)) - (y(22)+y(30)/y(28)*y(24));
    residual(9) = (y(21)) - (T(3)*T(10)*y(35));
    residual(10) = (y(22)) - (T(6)*T(10)*y(36));
    residual(11) = (y(33)) - (y(13)*params(9)/y(37));
    residual(12) = (y(34)) - (y(14)*params(10)/y(38));
    residual(13) = (y(23)) - (y(13)*params(11)/y(37)*T(11));
    residual(14) = (y(24)) - (T(11)*y(14)*params(12)/y(38));
    residual(15) = (y(29)/y(27)) - ((params(7)/y(9))^params(2)*T(12));
    residual(16) = (y(30)/y(28)) - (T(12)*(params(8)/y(10))^params(2));
    residual(17) = (y(27)) - ((1-params(3))*(y(3)+y(1)));
    residual(18) = (y(28)) - ((1-params(3))*(y(4)+y(2)));
    residual(19) = (y(35)^(-params(4))) - (params(5)*(1+y(31))*T(13));
    residual(20) = (y(36)^(-params(4))) - (params(5)*(1+y(32))*T(14));
    residual(21) = (y(33)) - ((1-params(3))*params(5)*T(15)*(y(44)+y(42)));
    residual(22) = (y(34)) - ((1-params(3))*params(5)*T(16)*(y(45)+y(43)));
    residual(23) = (y(35)) - (y(13)*params(13)+y(27)*y(19)-y(33)*y(25));
    residual(24) = (y(36)) - (y(14)*params(14)+y(28)*y(20)-y(34)*y(26));
    residual(25) = (y(39)) - (T(5)*y(35)/(T(8)*y(36)));
    residual(26) = (y(40)) - (T(23)^(1/(1-params(1))));
    residual(27) = (y(40)) - (y(39)*T(24));
    residual(28) = (y(37)) - ((1-params(15))*1.0+params(15)*y(5)+x(it_, 1));
    residual(29) = (y(38)) - (1.0*(1-params(16))+params(16)*y(6)+x(it_, 2));
    residual(30) = (y(7)) - (T(2)*params(7));
    residual(31) = (y(8)) - (T(2)*params(8));
    residual(32) = (y(9)) - (T(31)^T(1));
    residual(33) = (y(10)) - (T(36)^T(1));
    residual(34) = (y(11)) - (y(9)/T(2));
    residual(35) = (y(12)) - (y(10)/T(2));

end
