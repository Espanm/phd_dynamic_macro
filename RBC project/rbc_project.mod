// =========================================================
// Government Spending RBC Model - Italy Calibration
// Normalization: A = 1, N around 1/3
// =========================================================

var c invest k y n w r tau a g;
varexo eps_a eps_g;

parameters beta alpha delta theta rho_a rho_g sigma_a sigma_g g_ss;

// ---------------------------------------------------------
// Calibration
// ---------------------------------------------------------

beta    = 0.9718;
alpha   = 0.46718;
delta   = 0.036346;
theta   = 1.2786;

rho_a   = 0.68913;
sigma_a = 0.012113;

rho_g   = 0.56783;
sigma_g = 0.017086;

g_ss    = 0.30512;

// ---------------------------------------------------------
// Model
// ---------------------------------------------------------

model;

    // Euler equation
    1/c = beta * (1/c(+1)) * (1 + r(+1));

    // Labor supply
    w = theta/(1 - tau) * c/(1 - n);

    // Labor demand
    w = (1 - alpha) * y / n;

    // Rental rate of capital
    r = alpha * y / k(-1) - delta;

    // Government budget constraint
    tau = g / (w * n);

    // Capital accumulation
    k = (1 - delta) * k(-1) + invest;

    // Resource constraint
    y = c + invest + g;

    // Production function
    y = a * k(-1)^alpha * n^(1 - alpha);

    // Technology process
    log(a) = rho_a * log(a(-1)) + eps_a;

    // Government spending process
    log(g) = (1 - rho_g) * log(g_ss) + rho_g * log(g(-1)) + eps_g;

end;

// ---------------------------------------------------------
// Initial values
// ---------------------------------------------------------

initval;
    a      = 1;
    n      = 0.33333;
    y      = 1.8697;
    c      = 1.0810;
    invest = 0.48314;
    g      = 0.30512;
    k      = 13.363;
    w      = 2.9887;
    tau    = 0.30628;
    r      = 0.029022;
end;

// ---------------------------------------------------------
// Steady state and checks
// ---------------------------------------------------------

resid;
steady;
check;

// ---------------------------------------------------------
// Shocks
// ---------------------------------------------------------

shocks;
    var eps_a; stderr 0.012113;
    var eps_g; stderr 0.017086;
end;

// ---------------------------------------------------------
// Simulation / IRFs
// ---------------------------------------------------------

stoch_simul(order = 1, irf = 40)
    y c invest k n w r tau a g;