var y pi int y_gap rn y_nat a d n;
varexo eps_a eps_d eps_v;

parameters beta sigma phi theta phi_y phi_pi rho_i rho_a rho_d;

beta   = 0.99;
sigma  = 2;
phi    = 1;
theta  = 2/3;
phi_y  = 0.125;
phi_pi = 1.5;
rho_i  = 0.9;
rho_a  = 0.9;
rho_d  = 0.5;

model(linear);

pi = beta*pi(+1)
     + ((1-theta)*(1-beta*theta)/theta)*(sigma+phi)*y_gap;

y_gap = y_gap(+1)
        - (1/sigma)*(int - pi(+1) - rn)
        + d;

rn = sigma*((1+phi)/(sigma+phi))*(rho_a - 1)*a;

int = rho_i*int(-1)
      + (1-rho_i)*(phi_y*y_gap + phi_pi*pi)
      + eps_v;

y_nat = ((1+phi)/(sigma+phi))*a;

y_gap = y - y_nat;

a = rho_a*a(-1) + eps_a;

d = rho_d*d(-1) + eps_d;

n = y - a;

end;

steady;
check;

shocks;
var eps_a; stderr 0.01;
var eps_d; stderr 0.01;
var eps_v; stderr 0.01;
end;

estimated_params;
sigma,  normal_pdf,     2,    0.5;
theta,  beta_pdf,       0.5,  0.2;
phi_pi, normal_pdf,     1.5,  0.2;
rho_i,  beta_pdf,       0.5,  0.2;
rho_a,  beta_pdf,       0.5,  0.2;
rho_d,  beta_pdf,       0.5,  0.2;

stderr eps_a, inv_gamma_pdf, 0.01, 2;
stderr eps_d, inv_gamma_pdf, 0.01, 2;
stderr eps_v, inv_gamma_pdf, 0.01, 2;
end;

varobs y pi int;

estimation(
    datafile    = nk_data_dynare,
    mode_compute = 5,
    mode_check,
    mh_nblocks  = 2,
    mh_replic   = 20000,
    mh_drop     = 0.5,
    bayesian_irf,
    irf         = 20,
    graph_format = pdf
) y pi int;

shock_decomposition(parameter_set = posterior_mean) y pi int;