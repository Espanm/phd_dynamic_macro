function [y, T] = static_3(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  T(1)=(params(2)/(params(2)-(params(1)-1)))^(1/(params(1)-1));
  y(1)=T(1)*params(7);
  y(2)=T(1)*params(8);
end
