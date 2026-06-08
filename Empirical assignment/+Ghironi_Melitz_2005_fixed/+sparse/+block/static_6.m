function [y, T, residual, g1] = static_6(y, x, params, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(1, 1);
  T(25)=y(22)/(y(22)+y(23))*y(35)^(1-params(1))+y(23)/(y(22)+y(23))*(params(6)*y(1)/y(3))^(1-params(1));
  T(26)=y(21)/(y(21)+y(24))+y(24)/(y(21)+y(24))*(params(6)*y(35)*y(2)/y(4))^(1-params(1));
  T(27)=T(25)/T(26);
  residual(1)=(y(34))-(T(27)^(1/(1-params(1))));
if nargout > 3
    g1_v = NaN(1, 1);
g1_v(1)=(-(getPowerDeriv(T(27),1/(1-params(1)),1)*(T(26)*y(22)/(y(22)+y(23))*getPowerDeriv(y(35),1-params(1),1)-T(25)*y(24)/(y(21)+y(24))*getPowerDeriv(params(6)*y(35)*y(2)/y(4),1-params(1),1)*params(6)*y(2)/y(4))/(T(26)*T(26))));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 1, 1);
end
end
