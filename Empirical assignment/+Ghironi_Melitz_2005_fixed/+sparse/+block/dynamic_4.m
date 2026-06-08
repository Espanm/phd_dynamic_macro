function [y, T, residual, g1] = dynamic_4(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  T(30)=y(57)/(y(57)+y(58))*y(70)^(1-params(1))+y(58)/(y(57)+y(58))*(params(6)*y(36)/y(38))^(1-params(1));
  T(31)=y(56)/(y(56)+y(59))+y(59)/(y(56)+y(59))*(params(6)*y(70)*y(37)/y(39))^(1-params(1));
  T(32)=T(30)/T(31);
  residual(1)=(y(69))-(T(32)^(1/(1-params(1))));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=(-(getPowerDeriv(T(32),1/(1-params(1)),1)*(T(31)*y(57)/(y(57)+y(58))*getPowerDeriv(y(70),1-params(1),1)-T(30)*y(59)/(y(56)+y(59))*getPowerDeriv(params(6)*y(70)*y(37)/y(39),1-params(1),1)*params(6)*y(37)/y(39))/(T(31)*T(31))));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
