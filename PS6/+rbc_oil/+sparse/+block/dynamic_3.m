function [y, T, residual, g1] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(7, 1);
  y(16)=y(11)*params(4)/y(15);
  residual(1)=(y(16))-(y(12)*params(5)/(1-y(15)));
  residual(2)=(y(19))-(y(11)*(1-params(3)-params(4))/y(18));
  residual(3)=(y(11))-(y(12)+y(13)+y(19)*y(18));
  T(1)=y(20)*y(4)^params(3);
  T(2)=y(15)^params(4);
  T(3)=T(1)*T(2);
  T(4)=y(18)^(1-params(3)-params(4));
  residual(4)=(y(11))-(T(3)*T(4));
  residual(5)=(y(14))-(y(13)+y(4)*(1-params(2)));
  residual(6)=(1/y(12))-(params(1)*1/y(22)*(1+y(27)));
  residual(7)=(params(2)+y(17))-(y(11)*params(3)/y(4));
if nargout > 3
    g1_v = NaN(22, 1);
g1_v(1)=(-(T(4)*T(2)*y(20)*getPowerDeriv(y(4),params(3),1)));
g1_v(2)=(-(1-params(2)));
g1_v(3)=(-((-(y(11)*params(3)))/(y(4)*y(4))));
g1_v(4)=(-(y(11)*params(4)))/(y(15)*y(15))-y(12)*params(5)/((1-y(15))*(1-y(15)));
g1_v(5)=(-(T(4)*T(1)*getPowerDeriv(y(15),params(4),1)));
g1_v(6)=(-((-(y(11)*(1-params(3)-params(4))))/(y(18)*y(18))));
g1_v(7)=(-y(19));
g1_v(8)=(-(T(3)*getPowerDeriv(y(18),1-params(3)-params(4),1)));
g1_v(9)=(-1);
g1_v(10)=(-1);
g1_v(11)=params(4)/y(15);
g1_v(12)=(-((1-params(3)-params(4))/y(18)));
g1_v(13)=1;
g1_v(14)=1;
g1_v(15)=(-(params(3)/y(4)));
g1_v(16)=1;
g1_v(17)=(-(params(5)/(1-y(15))));
g1_v(18)=(-1);
g1_v(19)=(-1)/(y(12)*y(12));
g1_v(20)=1;
g1_v(21)=(-((1+y(27))*params(1)*(-1)/(y(22)*y(22))));
g1_v(22)=(-(params(1)*1/y(22)));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 7, 21);
end
end
