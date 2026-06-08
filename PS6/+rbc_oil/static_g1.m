function g1 = static_g1(T, y, x, params, T_flag)
% function g1 = static_g1(T, y, x, params, T_flag)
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
%   g1
%

if T_flag
    T = rbc_oil.static_g1_tt(T, y, x, params);
end
g1 = zeros(10, 10);
g1(1,1)=1;
g1(1,2)=(-1);
g1(1,3)=(-1);
g1(1,8)=(-y(9));
g1(1,9)=(-y(8));
g1(2,1)=1;
g1(2,4)=(-(T(4)*T(3)*y(10)*getPowerDeriv(y(4),params(3),1)));
g1(2,5)=(-(T(4)*T(2)*getPowerDeriv(y(5),params(4),1)));
g1(2,8)=(-(T(2)*T(3)*getPowerDeriv(y(8),1-params(3)-params(4),1)));
g1(2,10)=(-(T(4)*T(1)*T(3)));
g1(3,3)=(-1);
g1(3,4)=1-(1-params(2));
g1(4,2)=(-1)/(y(2)*y(2))-(1+y(7))*params(1)*(-1)/(y(2)*y(2));
g1(4,7)=(-(1/y(2)*params(1)));
g1(5,2)=(-(params(5)/(1-y(5))));
g1(5,5)=(-(y(2)*params(5)/((1-y(5))*(1-y(5)))));
g1(5,6)=1;
g1(6,1)=(-(params(4)/y(5)));
g1(6,5)=(-((-(y(1)*params(4)))/(y(5)*y(5))));
g1(6,6)=1;
g1(7,1)=(-(params(3)/y(4)));
g1(7,4)=(-((-(y(1)*params(3)))/(y(4)*y(4))));
g1(7,7)=1;
g1(8,1)=(-((1-params(3)-params(4))/y(8)));
g1(8,8)=(-((-(y(1)*(1-params(3)-params(4))))/(y(8)*y(8))));
g1(8,9)=1;
g1(9,10)=1/y(10)-params(6)*1/y(10);
g1(10,9)=1/y(9)-params(8)*1/y(9);

end
