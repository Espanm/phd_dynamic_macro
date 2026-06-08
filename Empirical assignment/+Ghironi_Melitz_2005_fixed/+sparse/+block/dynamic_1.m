function [y, T] = dynamic_1(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(66)=(1-params(15))*1.0+params(15)*y(31)+x(1);
  y(67)=1.0*(1-params(16))+params(16)*y(32)+x(2);
  T(1)=(params(2)/(params(2)-(params(1)-1)))^(1/(params(1)-1));
  y(36)=T(1)*params(7);
  y(37)=T(1)*params(8);
end
