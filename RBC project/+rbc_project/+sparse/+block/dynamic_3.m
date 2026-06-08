function [y, T, residual, g1] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(7, 1);
  y(18)=y(20)/(y(16)*y(15));
  residual(1)=(y(16))-((1-params(2))*y(14)/y(15));
  residual(2)=(y(14))-(y(20)+y(11)+y(12));
  T(1)=y(19)*y(3)^params(2);
  T(2)=y(15)^(1-params(2));
  residual(3)=(y(14))-(T(1)*T(2));
  residual(4)=(y(16))-(y(11)*params(4)/(1-y(18))/(1-y(15)));
  residual(5)=(y(13))-(y(3)*(1-params(3))+y(12));
  residual(6)=(y(17))-(params(2)*y(14)/y(3)-params(3));
  residual(7)=(1/y(11))-(params(1)*1/y(21)*(1+y(27)));
if nargout > 3
    g1_v = NaN(21, 1);
g1_v(1)=(-(T(2)*y(19)*getPowerDeriv(y(3),params(2),1)));
g1_v(2)=(-(1-params(3)));
g1_v(3)=(-((-(params(2)*y(14)))/(y(3)*y(3))));
g1_v(4)=(-((1-params(2))/y(15)));
g1_v(5)=1;
g1_v(6)=1;
g1_v(7)=(-(params(2)/y(3)));
g1_v(8)=(-1);
g1_v(9)=(-1);
g1_v(10)=(-((-((1-params(2))*y(14)))/(y(15)*y(15))));
g1_v(11)=(-(T(1)*getPowerDeriv(y(15),1-params(2),1)));
g1_v(12)=(-((y(11)*params(4)/(1-y(18))+(1-y(15))*y(11)*(-(params(4)*(-((-(y(16)*y(20)))/(y(16)*y(15)*y(16)*y(15))))))/((1-y(18))*(1-y(18))))/((1-y(15))*(1-y(15)))));
g1_v(13)=1;
g1_v(14)=1-y(11)*(-(params(4)*(-((-(y(15)*y(20)))/(y(16)*y(15)*y(16)*y(15))))))/((1-y(18))*(1-y(18)))/(1-y(15));
g1_v(15)=1;
g1_v(16)=1;
g1_v(17)=(-1);
g1_v(18)=(-(params(4)/(1-y(18))/(1-y(15))));
g1_v(19)=(-1)/(y(11)*y(11));
g1_v(20)=(-(params(1)*1/y(21)));
g1_v(21)=(-((1+y(27))*params(1)*(-1)/(y(21)*y(21))));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 7, 21);
end
end
