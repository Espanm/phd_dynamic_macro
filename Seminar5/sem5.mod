//==================================================
// Search and matching model - Dynare skeleton
//==================================================

var A Y C Q w u v n f q theta;
varexo eps_a;

parameters beta rho_a delta gamma psi eta s_w u_bar;
parameters A_bar Y_bar C_bar Q_bar w_bar u_ss v_bar n_bar f_bar q_bar theta_bar;
parameters h1 h2 chi b;

//--------------------------------------------------
// Parameter values
//--------------------------------------------------
beta  = 0.99;
rho_a = 0.95;
delta = 0.07;
gamma = 0.40;
psi   = 0.8;
eta   = 0.6;
s_w   = 0.7;
u_bar = 0.06;

//--------------------------------------------------
// Analytical steady state objects
//--------------------------------------------------
A_bar     = 1;
u_ss      = u_bar;
n_bar     = 1 - u_bar;
Y_bar     = A_bar*n_bar;

Q_bar     = beta;
f_bar     = delta*n_bar / (1 - (1-delta)*n_bar);
theta_bar = (f_bar/psi)^(1/(1-gamma));
q_bar     = psi*theta_bar^(-gamma);
v_bar     = theta_bar*u_ss;

h2        = (1 - beta*(1-delta))/q_bar;

// temporary ordering for calibration
w_bar     = eta*(A_bar + (1-delta)*Q_bar*theta_bar)/(1 - (1-eta)*s_w);
b         = s_w*w_bar;
h1        = 1 - (1-eta)*b*u_ss;

chi       = A_bar*(h1-eta)/(h1*h2 + eta*beta*(1-delta)*theta_bar);

C_bar     = Y_bar - chi*v_bar;
w_bar     = eta*(A_bar + (1-delta)*Q_bar*chi*theta_bar)/(1 - (1-eta)*s_w);
b         = s_w*w_bar;
h1        = 1 - (1-eta)*b*u_ss;

//--------------------------------------------------
// Model equations
//--------------------------------------------------
model;

    Y = A*n;
    Y = C + chi*v;
    Q = beta*(C/C(+1));
    chi/q = A - w + (1-delta)*Q(+1)*chi/q(+1);
    w = (1-eta)*b + eta*(A + (1-delta)*Q(+1)*chi*theta(+1));
    n = (1-delta)*n(-1) + f(-1)*(1 - (1-delta)*n(-1));
    u = 1 - n;
    theta = v/u;
    log(A) = rho_a*log(A(-1)) + eps_a;
    f = psi*theta^(1-gamma);
    q = psi*theta^(-gamma);

end;

//--------------------------------------------------
// Initial values: set equal to analytical steady state
//--------------------------------------------------
initval;
    A     = A_bar;
    Y     = Y_bar;
    C     = C_bar;
    Q     = Q_bar;
    w     = w_bar;
    u     = u_ss;
    v     = v_bar;
    n     = n_bar;
    f     = f_bar;
    q     = q_bar;
    theta = theta_bar;
    eps_a = 0;
end;

//--------------------------------------------------
// Compute and check steady state
//--------------------------------------------------
steady;
check;

//--------------------------------------------------
// Shock variance
//--------------------------------------------------
shocks;
    var eps_a = 0.007^2;
end;

//--------------------------------------------------
// Stochastic simulation
//--------------------------------------------------
stoch_simul(order=1, irf=20, periods=500);