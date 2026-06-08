function [g1, T_order, T] = dynamic_g1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T_order, T)
if nargin < 9
    T_order = -1;
    T = NaN(4, 1);
end
[T_order, T] = rbc_oil.sparse.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
g1_v = NaN(34, 1);
g1_v(1)=(-(T(4)*T(3)*y(20)*getPowerDeriv(y(4),params(3),1)));
g1_v(2)=(-(1-params(2)));
g1_v(3)=(-((-(y(11)*params(3)))/(y(4)*y(4))));
g1_v(4)=(-(params(8)*1/y(9)));
g1_v(5)=(-(params(6)*1/y(10)));
g1_v(6)=1;
g1_v(7)=1;
g1_v(8)=(-(params(4)/y(15)));
g1_v(9)=(-(params(3)/y(4)));
g1_v(10)=(-((1-params(3)-params(4))/y(18)));
g1_v(11)=(-1);
g1_v(12)=(-1)/(y(12)*y(12));
g1_v(13)=(-(params(5)/(1-y(15))));
g1_v(14)=(-1);
g1_v(15)=(-1);
g1_v(16)=1;
g1_v(17)=(-(T(4)*T(2)*getPowerDeriv(y(15),params(4),1)));
g1_v(18)=(-(y(12)*params(5)/((1-y(15))*(1-y(15)))));
g1_v(19)=(-((-(y(11)*params(4)))/(y(15)*y(15))));
g1_v(20)=1;
g1_v(21)=1;
g1_v(22)=1;
g1_v(23)=(-y(19));
g1_v(24)=(-(T(2)*T(3)*getPowerDeriv(y(18),1-params(3)-params(4),1)));
g1_v(25)=(-((-(y(11)*(1-params(3)-params(4))))/(y(18)*y(18))));
g1_v(26)=(-y(18));
g1_v(27)=1;
g1_v(28)=1/y(19);
g1_v(29)=(-(T(4)*T(1)*T(3)));
g1_v(30)=1/y(20);
g1_v(31)=(-((1+y(27))*params(1)*(-1)/(y(22)*y(22))));
g1_v(32)=(-(params(1)*1/y(22)));
g1_v(33)=(-params(7));
g1_v(34)=(-params(9));
if ~isoctave && matlab_ver_less_than('9.8')
    sparse_rowval = double(sparse_rowval);
    sparse_colval = double(sparse_colval);
end
g1 = sparse(sparse_rowval, sparse_colval, g1_v, 10, 32);
end
