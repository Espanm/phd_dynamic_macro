function [y, T] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(5)=params(2)*(1+params(3))/(params(2)+params(3))*(params(8)-1)*y(7);
  y(6)=(1+params(3))/(params(2)+params(3))*y(7);
end
