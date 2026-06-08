function [y, T, residual, g1] = dynamic_2(y, x, params, steady_state, sparse_rowval, sparse_colval, sparse_colptr, T)
residual=NaN(8, 1);
  y(17)=1-y(19);
  y(13)=y(12)*y(19);
  residual(1)=(y(16))-((1-params(6))*params(23)+params(6)*(y(12)+params(22)*(1-params(3))*y(26)*y(33)));
  residual(2)=(y(22))-(y(18)/y(17));
  residual(3)=(y(19))-((1-params(3))*y(8)+y(9)*(1-(1-params(3))*y(8)));
  residual(4)=(y(20))-(params(5)*y(22)^(1-params(4)));
  residual(5)=(y(13))-(y(14)+params(22)*y(18));
  residual(6)=(y(15))-(params(1)*y(14)/y(25));
  residual(7)=(params(22)/y(21))-(y(12)-y(16)+params(22)*(1-params(3))*y(26)/y(32));
  residual(8)=(y(21))-(params(5)*y(22)^(-params(4)));
if nargout > 3
    g1_v = NaN(23, 1);
g1_v(1)=(-(1-params(3)+y(9)*(-(1-params(3)))));
g1_v(2)=(-(1-(1-params(3))*y(8)));
g1_v(3)=1;
g1_v(4)=1;
g1_v(5)=(-(1/y(17)));
g1_v(6)=(-params(22));
g1_v(7)=(-(y(18)/(y(17)*y(17))));
g1_v(8)=1;
g1_v(9)=y(12);
g1_v(10)=1;
g1_v(11)=(-1);
g1_v(12)=(-(params(1)*1/y(25)));
g1_v(13)=1;
g1_v(14)=(-params(22))/(y(21)*y(21));
g1_v(15)=1;
g1_v(16)=1;
g1_v(17)=(-(params(5)*getPowerDeriv(y(22),1-params(4),1)));
g1_v(18)=(-(params(5)*getPowerDeriv(y(22),(-params(4)),1)));
g1_v(19)=(-(params(1)*(-y(14))/(y(25)*y(25))));
g1_v(20)=(-(params(6)*y(33)*params(22)*(1-params(3))));
g1_v(21)=(-(params(22)*(1-params(3))/y(32)));
g1_v(22)=(-((-(params(22)*(1-params(3))*y(26)))/(y(32)*y(32))));
g1_v(23)=(-(params(22)*(1-params(3))*y(26)*params(6)));
    if ~isoctave && matlab_ver_less_than('9.8')
        sparse_rowval = double(sparse_rowval);
        sparse_colval = double(sparse_colval);
    end
    g1 = sparse(sparse_rowval, sparse_colval, g1_v, 8, 24);
end
end
