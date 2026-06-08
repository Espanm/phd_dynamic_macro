function [y, T, residual, g1] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(3, 1);
  residual(1)=(y(10))-(params(5)*y(11)^(-params(4)));
  residual(2)=(params(22)/y(10))-(y(1)-y(5)+params(22)*y(4)*(1-params(3))/y(10));
  residual(3)=(y(5))-((1-params(6))*params(23)+params(6)*(y(1)+params(22)*y(4)*(1-params(3))*y(11)));
if nargout > 3
    g1_v = NaN(6, 1);
g1_v(1)=1;
g1_v(2)=(-params(22))/(y(10)*y(10))-(-(params(22)*y(4)*(1-params(3))))/(y(10)*y(10));
g1_v(3)=1;
g1_v(4)=1;
g1_v(5)=(-(params(5)*getPowerDeriv(y(11),(-params(4)),1)));
g1_v(6)=(-(params(22)*y(4)*(1-params(3))*params(6)));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 3, 3);
end
end
