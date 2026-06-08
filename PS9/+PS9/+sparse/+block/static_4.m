function [y, T] = static_4(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(6)=params(3)*(1+params(4))/(params(3)+params(4))*(params(10)-1)*y(8);
  y(7)=(1+params(4))/(params(3)+params(4))*y(8);
end
