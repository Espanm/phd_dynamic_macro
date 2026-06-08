var y c i k n a;
varexo e;

parameters alpha beta delta rho sigma theta;

% ===== Calibrated parameters =====
alpha = 0.4994;
beta  = 0.7861;
delta = 0.2272;
rho   = 0.6521;
sigma = 0.0112;
theta = 1.2956;

model;
    % Resource constraint
    y = c + i;

    % Production
    y = exp(a)*k(-1)^alpha*n^(1-alpha);

    % Capital accumulation
    k = (1-delta)*k(-1) + i;

    % Euler equation
    1/c = beta*(1/c(+1))*(alpha*exp(a(+1))*k^(alpha-1)*n(+1)^(1-alpha) + 1 - delta);

    % Intratemporal condition
    theta*c/(1-n) = (1-alpha)*y/n;

    % Technology
    a = rho*a(-1) + sigma*e;
end;

initval;
    a = 0;
    n = 1/3;
    k = ((alpha)/(1/beta - 1 + delta))^(1/(1-alpha))*n;
    y = k^alpha*n^(1-alpha);
    i = delta*k;
    c = y - i;
end;

steady;
check;

shocks;
    var e = 1;
end;

stoch_simul(order=1, hp_filter=1600, irf=0)
    y c i n;