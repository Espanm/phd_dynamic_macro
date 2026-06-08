function [y, T] = static_4(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(9)=params(5)*y(11)^(1-params(4));
end
