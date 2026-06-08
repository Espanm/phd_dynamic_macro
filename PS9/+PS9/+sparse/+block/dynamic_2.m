function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(7, 1);
  residual(1)=(y(17))-(y(13)-y(19));
  residual(2)=(y(13))-(y(22)+y(20));
  residual(3)=(y(16))-(params(9)*y(4)+(1-params(9))*(y(17)*params(7)+y(14)*params(8))+x(3));
  residual(4)=(y(23))-(y(15)+y(11)-y(14));
  residual(5)=(y(14))-(params(1)*y(26)+(1-params(5))*(1-params(1)*params(5))/params(5)*(params(3)+params(4))*y(17)+(1-params(5))*(1-params(1)*params(5))/params(5)*(y(23)-params(3)*y(13)-params(4)*y(22)));
  T(1)=(1-params(6))*(1-params(1)*params(6))/(params(6)*(1+params(4)*params(2)));
  residual(6)=(y(15))-(params(1)*y(27)-(y(23)-params(3)*y(13)-params(4)*y(22))*T(1)+y(24));
  residual(7)=(y(17))-(y(29)-1/params(3)*(y(16)-y(26)-y(18))+y(21));
if nargout > 3
    g1_v = NaN(27, 1);
g1_v(1)=(-params(9));
g1_v(2)=(-1);
g1_v(3)=(-1);
g1_v(4)=1;
g1_v(5)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(-params(3))));
g1_v(6)=T(1)*(-params(3));
g1_v(7)=(-1);
g1_v(8)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(-params(4))));
g1_v(9)=T(1)*(-params(4));
g1_v(10)=1;
g1_v(11)=1/params(3);
g1_v(12)=1;
g1_v(13)=(-((1-params(5))*(1-params(1)*params(5))/params(5)));
g1_v(14)=T(1);
g1_v(15)=(-((1-params(9))*params(8)));
g1_v(16)=1;
g1_v(17)=1;
g1_v(18)=(-1);
g1_v(19)=1;
g1_v(20)=1;
g1_v(21)=(-((1-params(9))*params(7)));
g1_v(22)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(params(3)+params(4))));
g1_v(23)=1;
g1_v(24)=(-params(1));
g1_v(25)=(-(1/params(3)));
g1_v(26)=(-params(1));
g1_v(27)=(-1);
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 7, 21);
end
end
