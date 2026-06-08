function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
% function g1 = dynamic_g1(T, y, x, params, steady_state, it_, T_flag)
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
%   g1
%

if T_flag
    T = sem5.dynamic_g1_tt(T, y, x, params, steady_state, it_);
end
g1 = zeros(11, 19);
g1(1,4)=(-y(11));
g1(1,5)=1;
g1(1,11)=(-y(4));
g1(2,5)=1;
g1(2,6)=(-1);
g1(2,10)=(-params(22));
g1(3,6)=(-(params(1)*1/y(15)));
g1(3,15)=(-(params(1)*(-y(6))/(y(15)*y(15))));
g1(3,7)=1;
g1(4,4)=(-1);
g1(4,16)=(-(params(22)*(1-params(3))/y(17)));
g1(4,8)=1;
g1(4,13)=(-params(22))/(y(13)*y(13));
g1(4,17)=(-((-(params(22)*(1-params(3))*y(16)))/(y(17)*y(17))));
g1(5,4)=(-params(6));
g1(5,16)=(-(params(6)*y(18)*params(22)*(1-params(3))));
g1(5,8)=1;
g1(5,18)=(-(params(22)*(1-params(3))*y(16)*params(6)));
g1(6,2)=(-(1-params(3)+y(3)*(-(1-params(3)))));
g1(6,11)=1;
g1(6,3)=(-(1-(1-params(3))*y(2)));
g1(7,9)=1;
g1(7,11)=1;
g1(8,9)=(-((-y(10))/(y(9)*y(9))));
g1(8,10)=(-(1/y(9)));
g1(8,14)=1;
g1(9,1)=(-(params(2)*1/y(1)));
g1(9,4)=1/y(4);
g1(9,19)=(-1);
g1(10,12)=1;
g1(10,14)=(-(params(5)*getPowerDeriv(y(14),1-params(4),1)));
g1(11,13)=1;
g1(11,14)=(-(params(5)*getPowerDeriv(y(14),(-params(4)),1)));

end
