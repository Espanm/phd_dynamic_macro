function [g1, T_order, T] = dynamic_g1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T_order, T)
if nargin < 9
    T_order = -1;
    T = NaN(3, 1);
end
[T_order, T] = rbc_project.sparse.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
g1_v = NaN(34, 1);
g1_v(1)=(-((-(params(2)*y(14)))/(y(3)*y(3))));
g1_v(2)=(-(1-params(3)));
g1_v(3)=(-(T(3)*y(19)*getPowerDeriv(y(3),params(2),1)));
g1_v(4)=(-(params(5)*1/y(9)));
g1_v(5)=(-(params(6)*1/y(10)));
g1_v(6)=(-1)/(y(11)*y(11));
g1_v(7)=(-(params(4)/(1-y(18))/(1-y(15))));
g1_v(8)=(-1);
g1_v(9)=(-1);
g1_v(10)=(-1);
g1_v(11)=1;
g1_v(12)=(-((1-params(2))/y(15)));
g1_v(13)=(-(params(2)/y(3)));
g1_v(14)=1;
g1_v(15)=1;
g1_v(16)=(-(y(11)*params(4)/(1-y(18))/((1-y(15))*(1-y(15)))));
g1_v(17)=(-((-((1-params(2))*y(14)))/(y(15)*y(15))));
g1_v(18)=(-((-(y(16)*y(20)))/(y(16)*y(15)*y(16)*y(15))));
g1_v(19)=(-(T(2)*getPowerDeriv(y(15),1-params(2),1)));
g1_v(20)=1;
g1_v(21)=1;
g1_v(22)=(-((-(y(15)*y(20)))/(y(16)*y(15)*y(16)*y(15))));
g1_v(23)=1;
g1_v(24)=(-(y(11)*params(4)/((1-y(18))*(1-y(18)))/(1-y(15))));
g1_v(25)=1;
g1_v(26)=(-(T(1)*T(3)));
g1_v(27)=1/y(19);
g1_v(28)=(-(1/(y(16)*y(15))));
g1_v(29)=(-1);
g1_v(30)=1/y(20);
g1_v(31)=(-((1+y(27))*params(1)*(-1)/(y(21)*y(21))));
g1_v(32)=(-(params(1)*1/y(21)));
g1_v(33)=(-1);
g1_v(34)=(-1);
if ~isoctave && matlab_ver_less_than('9.8')
    sparse_rowval = double(sparse_rowval);
    sparse_colval = double(sparse_colval);
end
g1 = sparse(sparse_rowval, sparse_colval, g1_v, 10, 32);
end
