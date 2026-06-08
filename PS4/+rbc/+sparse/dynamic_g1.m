function [g1, T_order, T] = dynamic_g1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T_order, T)
if nargin < 9
    T_order = -1;
    T = NaN(6, 1);
end
[T_order, T] = rbc.sparse.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
g1_v = NaN(21, 1);
g1_v(1)=(-(T(2)*exp(y(12))*getPowerDeriv(y(4),params(1),1)));
g1_v(2)=(-(1-params(3)));
g1_v(3)=(-params(4));
g1_v(4)=1;
g1_v(5)=1;
g1_v(6)=(-((1-params(1))/y(11)));
g1_v(7)=(-1);
g1_v(8)=(-1)/(y(8)*y(8));
g1_v(9)=params(6)/(1-y(11));
g1_v(10)=(-1);
g1_v(11)=(-1);
g1_v(12)=1;
g1_v(13)=(-(T(3)*T(5)*params(1)*exp(y(18))*getPowerDeriv(y(10),params(1)-1,1)));
g1_v(14)=(-(T(1)*getPowerDeriv(y(11),1-params(1),1)));
g1_v(15)=y(8)*params(6)/((1-y(11))*(1-y(11)))-(-(y(7)*(1-params(1))))/(y(11)*y(11));
g1_v(16)=(-(T(1)*T(2)));
g1_v(17)=1;
g1_v(18)=(-(T(6)*params(2)*(-1)/(y(14)*y(14))));
g1_v(19)=(-(T(3)*T(4)*getPowerDeriv(y(17),1-params(1),1)));
g1_v(20)=(-(T(3)*T(4)*T(5)));
g1_v(21)=(-params(5));
if ~isoctave && matlab_ver_less_than('9.8')
    sparse_rowval = double(sparse_rowval);
    sparse_colval = double(sparse_colval);
end
g1 = sparse(sparse_rowval, sparse_colval, g1_v, 6, 19);
end
