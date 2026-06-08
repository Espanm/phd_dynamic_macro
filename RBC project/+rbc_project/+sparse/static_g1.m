function [g1, T_order, T] = static_g1(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T_order, T)
if nargin < 8
    T_order = -1;
    T = NaN(3, 1);
end
[T_order, T] = rbc_project.sparse.static_g1_tt(y, x, params, T_order, T);
g1_v = NaN(28, 1);
g1_v(1)=(-1)/(y(1)*y(1))-(1+y(7))*params(1)*(-1)/(y(1)*y(1));
g1_v(2)=(-(params(4)/(1-y(8))/(1-y(5))));
g1_v(3)=(-1);
g1_v(4)=(-1);
g1_v(5)=(-1);
g1_v(6)=(-((-(params(2)*y(4)))/(y(3)*y(3))));
g1_v(7)=1-(1-params(3));
g1_v(8)=(-(T(3)*y(9)*getPowerDeriv(y(3),params(2),1)));
g1_v(9)=(-((1-params(2))/y(5)));
g1_v(10)=(-(params(2)/y(3)));
g1_v(11)=1;
g1_v(12)=1;
g1_v(13)=(-(y(1)*params(4)/(1-y(8))/((1-y(5))*(1-y(5)))));
g1_v(14)=(-((-((1-params(2))*y(4)))/(y(5)*y(5))));
g1_v(15)=(-((-(y(6)*y(10)))/(y(6)*y(5)*y(6)*y(5))));
g1_v(16)=(-(T(2)*getPowerDeriv(y(5),1-params(2),1)));
g1_v(17)=1;
g1_v(18)=1;
g1_v(19)=(-((-(y(5)*y(10)))/(y(6)*y(5)*y(6)*y(5))));
g1_v(20)=(-(1/y(1)*params(1)));
g1_v(21)=1;
g1_v(22)=(-(y(1)*params(4)/((1-y(8))*(1-y(8)))/(1-y(5))));
g1_v(23)=1;
g1_v(24)=(-(T(1)*T(3)));
g1_v(25)=1/y(9)-params(5)*1/y(9);
g1_v(26)=(-(1/(y(6)*y(5))));
g1_v(27)=(-1);
g1_v(28)=1/y(10)-params(6)*1/y(10);
if ~isoctave && matlab_ver_less_than('9.8')
    sparse_rowval = double(sparse_rowval);
    sparse_colval = double(sparse_colval);
end
g1 = sparse(sparse_rowval, sparse_colval, g1_v, 10, 10);
end
