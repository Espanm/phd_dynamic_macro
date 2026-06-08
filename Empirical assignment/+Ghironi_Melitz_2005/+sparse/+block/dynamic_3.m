function [y, T] = dynamic_3(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
  y(40)=y(38)/T(1);
  y(41)=y(39)/T(1);
  y(69)=y(68)*((y(56)+y(59))/(y(57)+y(58)))^((-1)/(params(1)-1));
end
