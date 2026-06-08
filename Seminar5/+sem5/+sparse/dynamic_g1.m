function [g1, T_order, T] = dynamic_g1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T_order, T)
if nargin < 9
    T_order = -1;
    T = NaN(0, 1);
end
[T_order, T] = sem5.sparse.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
g1_v = NaN(33, 1);
g1_v(1)=(-(params(2)*1/y(1)));
g1_v(2)=(-(1-params(3)+y(9)*(-(1-params(3)))));
g1_v(3)=(-(1-(1-params(3))*y(8)));
g1_v(4)=(-y(19));
g1_v(5)=(-1);
g1_v(6)=(-params(6));
g1_v(7)=1/y(12);
g1_v(8)=1;
g1_v(9)=1;
g1_v(10)=(-1);
g1_v(11)=(-(params(1)*1/y(25)));
g1_v(12)=1;
g1_v(13)=1;
g1_v(14)=1;
g1_v(15)=1;
g1_v(16)=(-((-y(18))/(y(17)*y(17))));
g1_v(17)=(-params(22));
g1_v(18)=(-(1/y(17)));
g1_v(19)=(-y(12));
g1_v(20)=1;
g1_v(21)=1;
g1_v(22)=1;
g1_v(23)=(-params(22))/(y(21)*y(21));
g1_v(24)=1;
g1_v(25)=1;
g1_v(26)=(-(params(5)*getPowerDeriv(y(22),1-params(4),1)));
g1_v(27)=(-(params(5)*getPowerDeriv(y(22),(-params(4)),1)));
g1_v(28)=(-(params(1)*(-y(14))/(y(25)*y(25))));
g1_v(29)=(-(params(22)*(1-params(3))/y(32)));
g1_v(30)=(-(params(6)*y(33)*params(22)*(1-params(3))));
g1_v(31)=(-((-(params(22)*(1-params(3))*y(26)))/(y(32)*y(32))));
g1_v(32)=(-(params(22)*(1-params(3))*y(26)*params(6)));
g1_v(33)=(-1);
if ~isoctave && matlab_ver_less_than('9.8')
    sparse_rowval = double(sparse_rowval);
    sparse_colval = double(sparse_colval);
end
g1 = sparse(sparse_rowval, sparse_colval, g1_v, 11, 34);
end
