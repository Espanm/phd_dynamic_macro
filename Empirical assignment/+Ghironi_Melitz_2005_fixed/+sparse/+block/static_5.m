function [y, T] = static_5(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(5)=y(3)/T(1);
  y(6)=y(4)/T(1);
  y(34)=y(33)*((y(21)+y(24))/(y(22)+y(23)))^((-1)/(params(1)-1));
end
