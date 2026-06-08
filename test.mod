var y;
varexo e;
parameters rho;

rho = 0.9;

model;
y = rho*y(-1) + e;
end;

initval;
y = 0;
end;

shocks;
var e = 1;
end;

stoch_simul(order=1, irf=5);