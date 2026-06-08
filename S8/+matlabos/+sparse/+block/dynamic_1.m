function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(16)=params(3)*y(8)+x(2);
  y(15)=params(2)*y(7)+x(1);
  y(13)=y(15)*(1-params(2))*(1+params(5))/(params(5)+params(4))*(-params(4));
end
