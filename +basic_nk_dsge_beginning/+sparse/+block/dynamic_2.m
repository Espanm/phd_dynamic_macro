function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(2, 1);
  y(14)=params(9)+y(9)*params(6)+y(10)*params(7)+y(16);
  residual(1)=(y(9))-(params(1)*y(17)+(params(5)+params(4))*(1-params(8))*(1-params(8)*params(1))/params(8)*y(10));
  residual(2)=(y(10))-(y(18)-1/params(4)*(y(14)-y(17)-y(13)));
if nargout > 3
    g1_v = NaN(4, 1);
g1_v(1)=1;
g1_v(2)=1/params(4)*params(6);
g1_v(3)=(-((params(5)+params(4))*(1-params(8))*(1-params(8)*params(1))/params(8)));
g1_v(4)=1+1/params(4)*params(7);
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 2, 2);
end
end
