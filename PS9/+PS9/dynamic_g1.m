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
    T = PS9.dynamic_g1_tt(T, y, x, params, steady_state, it_);
end
g1 = zeros(12, 24);
g1(1,6)=(-(T(1)*(-params(3))));
g1(1,7)=1;
g1(1,18)=(-params(1));
g1(1,10)=(-(T(1)*(params(3)+params(4))));
g1(1,15)=(-(T(1)*(-params(4))));
g1(1,16)=(-T(1));
g1(2,6)=T(2)*(-params(3));
g1(2,8)=1;
g1(2,19)=(-params(1));
g1(2,15)=T(2)*(-params(4));
g1(2,16)=T(2);
g1(2,17)=(-1);
g1(3,18)=(-(1/params(3)));
g1(3,9)=1/params(3);
g1(3,10)=1;
g1(3,20)=(-1);
g1(3,11)=(-(1/params(3)));
g1(3,14)=(-1);
g1(4,11)=1;
g1(4,13)=(-(params(3)*(1+params(4))/(params(3)+params(4))*(params(10)-1)));
g1(5,7)=(-((1-params(9))*params(8)));
g1(5,1)=(-params(9));
g1(5,9)=1;
g1(5,10)=(-((1-params(9))*params(7)));
g1(5,23)=(-1);
g1(6,12)=1;
g1(6,13)=(-((1+params(4))/(params(3)+params(4))));
g1(7,6)=(-1);
g1(7,10)=1;
g1(7,12)=1;
g1(8,2)=(-params(10));
g1(8,13)=1;
g1(8,21)=(-1);
g1(9,3)=(-params(11));
g1(9,14)=1;
g1(9,22)=(-1);
g1(10,7)=1;
g1(10,8)=(-1);
g1(10,4)=(-1);
g1(10,16)=1;
g1(11,5)=(-params(12));
g1(11,17)=1;
g1(11,24)=(-1);
g1(12,6)=1;
g1(12,13)=(-1);
g1(12,15)=(-1);

end
