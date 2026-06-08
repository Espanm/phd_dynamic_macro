var y c i k n w r o q a;
varexo e_a e_q;

parameters beta delta alpha gamma theta rho_a sigma_a rho_q sigma_q;
parameters s_o a_ss q_ss y_ss r_ss k_ss i_ss o_ss c_ss n_ss w_ss;

// --------------------------------------------------
// 1. Calibration
// --------------------------------------------------
beta    = 0.99;
delta   = 0.025;
alpha   = 0.33;
rho_a   = 0.95;
sigma_a = 0.01;
rho_q   = 0.70;
sigma_q = 0.15;

s_o   = 0.04;
gamma = 1 - alpha - s_o;

a_ss = 1;
q_ss = 1;
y_ss = 1;

r_ss = 1/beta - 1;
k_ss = alpha/(r_ss + delta) * y_ss;
i_ss = delta * k_ss;
o_ss = s_o * y_ss / q_ss;
c_ss = y_ss - i_ss - q_ss*o_ss;
n_ss = ( y_ss / (a_ss * k_ss^alpha * o_ss^(1-alpha-gamma)) )^(1/gamma);
w_ss = gamma * y_ss / n_ss;

theta = w_ss * (1 - n_ss) / c_ss;

// --------------------------------------------------
// 2. Model
// --------------------------------------------------
model;
    y = c + i + q*o;
    y = a*k(-1)^alpha * n^gamma * o^(1-alpha-gamma);
    k = (1-delta)*k(-1) + i;

    1/c = beta*(1/c(+1))*(1 + r(+1));
    w = theta*c/(1-n);

    w = gamma*y/n;
    r + delta = alpha*y/k(-1);
    q = (1-alpha-gamma)*y/o;

    log(a) = rho_a*log(a(-1)) + sigma_a*e_a;
    log(q) = rho_q*log(q(-1)) + sigma_q*e_q;
end;

// --------------------------------------------------
// 3. Steady state
// --------------------------------------------------
steady_state_model;
    a = a_ss;
    q = q_ss;
    y = y_ss;
    r = r_ss;
    k = k_ss;
    i = i_ss;
    o = o_ss;
    c = c_ss;
    n = n_ss;
    w = w_ss;
end;

steady;
check;

// --------------------------------------------------
// 4. One-time unexpected 10% oil price shock
// --------------------------------------------------
shocks;
    var e_a; stderr 0;
    var e_q; stderr (log(1.10)/sigma_q);
end;

// --------------------------------------------------
// 5. Stochastic IRFs
// --------------------------------------------------
stoch_simul(order=1, irf=40, nograph) y c i n q o w r k a;