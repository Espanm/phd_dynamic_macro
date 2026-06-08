var y pi pi_w i y_gap rn y_nat a d n omega u;
varexo eps_a eps_d eps_v eps_u;

parameters beta epsilon_w sigma phi theta theta_w phi_y phi_pi rho_i rho_a rho_d rho_u;

beta      = 0.99;
epsilon_w = 4;
sigma     = 1;
phi       = 1;
theta     = 2/3;
theta_w   = 0.75;
phi_pi    = 1.5;
phi_y     = 0.125;
rho_i     = 0.9;
rho_a     = 0.9;
rho_d     = 0.5;
rho_u     = 0.5;

model(linear);

pi = beta*pi(+1)
     + ((1-theta)*(1-beta*theta)/theta)*(sigma+phi)*y_gap
     + ((1-theta)*(1-beta*theta)/theta)*(omega - sigma*y - phi*n);

pi_w = beta*pi_w(+1)
       - ((1-theta_w)*(1-beta*theta_w))/(theta_w*(1+epsilon_w*phi))
         *(omega - sigma*y - phi*n)
       + u;

y_gap = y_gap(+1)
        - (1/sigma)*(i - pi(+1) - rn)
        + d;

rn = sigma*((1+phi)/(sigma+phi))*(rho_a - 1)*a;

i = rho_i*i(-1)
    + (1-rho_i)*(phi_y*y_gap + phi_pi*pi)
    + eps_v;

y_nat = ((1+phi)/(sigma+phi))*a;

y_gap = y - y_nat;

a = rho_a*a(-1) + eps_a;

d = rho_d*d(-1) + eps_d;

omega = omega(-1) + pi_w - pi;

u = rho_u*u(-1) + eps_u;

y = a + n;

end;


steady;
check;

shocks;
var eps_a; stderr 0.01;
var eps_d; stderr 0.01;
var eps_v; stderr 0.01;
var eps_u; stderr 0.01;
end;


estimated_params;

sigma,   normal_pdf,    2.00, 0.5;
theta,   beta_pdf,      0.50, 0.2;
theta_w, beta_pdf,      0.50, 0.2;
phi_pi,  normal_pdf,    1.50, 0.5;

rho_i,   beta_pdf,      0.50, 0.2;
rho_a,   beta_pdf,      0.50, 0.2;
rho_d,   beta_pdf,      0.50, 0.2;
rho_u,   beta_pdf,      0.50, 0.2;

stderr eps_a, inv_gamma_pdf, 0.01, 2.0;
stderr eps_d, inv_gamma_pdf, 0.01, 2.0;
stderr eps_v, inv_gamma_pdf, 0.01, 2.0;
stderr eps_u, inv_gamma_pdf, 0.01, 2.0;

end;


varobs y pi pi_w i;

estimation(
    datafile      = nk_sticky_wage_data,
    mode_compute  = 5,
    mode_check,
    mcmc_jumping_covariance = identity_matrix,
    mh_jscale     = 0.03,
    mh_nblocks    = 2,
    mh_replic     = 20000,
    mh_drop       = 0.5,
    bayesian_irf,
    irf           = 20,
    graph_format  = pdf
) y pi pi_w i;

shock_decomposition(parameter_set = posterior_mean) y pi pi_w i;