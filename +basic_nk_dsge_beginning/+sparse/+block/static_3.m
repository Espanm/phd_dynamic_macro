function [y, T] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(4)=(1+params(5))/(params(5)+params(4))*y(7);
  y(5)=params(9)-y(7)*(1+params(5))/(params(5)+params(4))*params(4)*(1-params(2));
end
