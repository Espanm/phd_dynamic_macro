function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(5, 1);
  T(1)=exp(y(12));
  T(2)=T(1)*y(4)^params(1);
  T(3)=y(11)^(1-params(1));
  residual(1)=(y(7))-(T(2)*T(3));
  residual(2)=(y(7))-(y(8)+y(9));
  residual(3)=(y(10))-(y(9)+y(4)*(1-params(3)));
  T(4)=params(1)*exp(y(18));
  T(5)=T(4)*y(10)^(params(1)-1);
  T(6)=y(17)^(1-params(1));
  T(7)=1+T(5)*T(6)-params(3);
  residual(4)=(1/y(8))-(params(2)*1/y(14)*T(7));
  residual(5)=(y(8)*params(6)/(1-y(11)))-(y(7)*(1-params(1))/y(11));
if nargout > 3
    g1_v = NaN(16, 1);
g1_v(1)=(-(T(3)*T(1)*getPowerDeriv(y(4),params(1),1)));
g1_v(2)=(-(1-params(3)));
g1_v(3)=1;
g1_v(4)=1;
g1_v(5)=(-((1-params(1))/y(11)));
g1_v(6)=(-1);
g1_v(7)=(-1);
g1_v(8)=1;
g1_v(9)=(-(params(2)*1/y(14)*T(6)*T(4)*getPowerDeriv(y(10),params(1)-1,1)));
g1_v(10)=(-1);
g1_v(11)=(-1)/(y(8)*y(8));
g1_v(12)=params(6)/(1-y(11));
g1_v(13)=(-(T(2)*getPowerDeriv(y(11),1-params(1),1)));
g1_v(14)=y(8)*params(6)/((1-y(11))*(1-y(11)))-(-(y(7)*(1-params(1))))/(y(11)*y(11));
g1_v(15)=(-(T(7)*params(2)*(-1)/(y(14)*y(14))));
g1_v(16)=(-(params(2)*1/y(14)*T(5)*getPowerDeriv(y(17),1-params(1),1)));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 5, 15);
end
end
