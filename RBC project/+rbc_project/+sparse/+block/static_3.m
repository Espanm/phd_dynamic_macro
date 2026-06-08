function [y, T, residual, g1] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(8, 1);
  residual(1)=(y(6))-((1-params(2))*y(4)/y(5));
  residual(2)=(y(7))-(params(2)*y(4)/y(3)-params(3));
  residual(3)=(y(8))-(y(10)/(y(6)*y(5)));
  residual(4)=(y(3))-(y(3)*(1-params(3))+y(2));
  residual(5)=(y(4))-(y(10)+y(1)+y(2));
  T(3)=y(9)*y(3)^params(2);
  T(4)=y(5)^(1-params(2));
  residual(6)=(y(4))-(T(3)*T(4));
  residual(7)=(1/y(1))-(1/y(1)*params(1)*(1+y(7)));
  residual(8)=(y(6))-(y(1)*params(4)/(1-y(8))/(1-y(5)));
if nargout > 3
    g1_v = NaN(23, 1);
g1_v(1)=1;
g1_v(2)=(-((-(y(5)*y(10)))/(y(6)*y(5)*y(6)*y(5))));
g1_v(3)=1;
g1_v(4)=(-((1-params(2))/y(5)));
g1_v(5)=(-(params(2)/y(3)));
g1_v(6)=1;
g1_v(7)=1;
g1_v(8)=1;
g1_v(9)=(-(y(1)*params(4)/((1-y(8))*(1-y(8)))/(1-y(5))));
g1_v(10)=(-((-(params(2)*y(4)))/(y(3)*y(3))));
g1_v(11)=1-(1-params(3));
g1_v(12)=(-(T(4)*y(9)*getPowerDeriv(y(3),params(2),1)));
g1_v(13)=(-1);
g1_v(14)=(-1);
g1_v(15)=(-((-((1-params(2))*y(4)))/(y(5)*y(5))));
g1_v(16)=(-((-(y(6)*y(10)))/(y(6)*y(5)*y(6)*y(5))));
g1_v(17)=(-(T(3)*getPowerDeriv(y(5),1-params(2),1)));
g1_v(18)=(-(y(1)*params(4)/(1-y(8))/((1-y(5))*(1-y(5)))));
g1_v(19)=1;
g1_v(20)=(-(1/y(1)*params(1)));
g1_v(21)=(-1);
g1_v(22)=(-1)/(y(1)*y(1))-(1+y(7))*params(1)*(-1)/(y(1)*y(1));
g1_v(23)=(-(params(4)/(1-y(8))/(1-y(5))));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 8, 8);
end
end
