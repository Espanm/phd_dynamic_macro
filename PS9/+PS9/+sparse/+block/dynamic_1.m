function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(20)=params(10)*y(8)+x(1);
  y(21)=params(11)*y(9)+x(2);
  y(24)=params(12)*y(12)+x(4);
  y(18)=params(3)*(1+params(4))/(params(3)+params(4))*(params(10)-1)*y(20);
  y(19)=(1+params(4))/(params(3)+params(4))*y(20);
end
