function [y, T, residual, g1] = static_5(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(7, 1);
  residual(1)=(y(4))-(y(4)*params(9)+(1-params(9))*(y(5)*params(7)+y(2)*params(8))+x(3));
  residual(2)=(y(5))-(y(1)-y(7));
  residual(3)=(y(2))-(y(2)*params(1)+(1-params(5))*(1-params(1)*params(5))/params(5)*(params(3)+params(4))*y(5)+(1-params(5))*(1-params(1)*params(5))/params(5)*(y(11)-params(3)*y(1)-params(4)*y(10)));
  T(1)=(1-params(6))*(1-params(1)*params(6))/(params(6)*(1+params(4)*params(2)));
  residual(4)=(y(3))-(params(1)*y(3)-(y(11)-params(3)*y(1)-params(4)*y(10))*T(1)+y(12));
  residual(5)=(y(11))-(y(11)+y(3)-y(2));
  residual(6)=(y(5))-(y(5)-1/params(3)*(y(4)-y(2)-y(6))+y(9));
  residual(7)=(y(1))-(y(10)+y(8));
if nargout > 3
    g1_v = NaN(20, 1);
g1_v(1)=1-params(9);
g1_v(2)=1/params(3);
g1_v(3)=(-((1-params(9))*params(7)));
g1_v(4)=1;
g1_v(5)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(params(3)+params(4))));
g1_v(6)=(-1);
g1_v(7)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(-params(3))));
g1_v(8)=T(1)*(-params(3));
g1_v(9)=1;
g1_v(10)=(-((1-params(5))*(1-params(1)*params(5))/params(5)));
g1_v(11)=T(1);
g1_v(12)=1-params(1);
g1_v(13)=(-1);
g1_v(14)=(-((1-params(9))*params(8)));
g1_v(15)=1-params(1);
g1_v(16)=1;
g1_v(17)=(-(1/params(3)));
g1_v(18)=(-((1-params(5))*(1-params(1)*params(5))/params(5)*(-params(4))));
g1_v(19)=T(1)*(-params(4));
g1_v(20)=(-1);
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 7, 7);
end
end
