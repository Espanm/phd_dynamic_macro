// Basic New Keynesian DSGE model with SMM estimation

var pi          ${\pi}$                 (long_name='inflation')
    y_gap       ${ytilde}$              (long_name='output gap')
    y           ${y}$                   (long_name='output')
    y_nat       ${y^n}$                 (long_name='natural output')
    r_nat       ${r^{nat}}$             (long_name='natural interest rate')
    i           ${i}$                   (long_name='nominal interest rate')
    a           ${a}$                   (long_name='AR(1) technology shock process')
    nu          ${\nu}$                 (long_name='monetary policy shock')
    gdp         ${gdp}$                 (long_name='observed output')
    infl        ${infl}$                (long_name='observed inflation')
    irate       ${irate}$               (long_name='observed nominal interest rate')
;

varexo  eps_a       ${\varepsilon_a}$       (long_name='technology shock')
        eps_nu      ${\varepsilon_\nu}$     (long_name='monetary policy shock')
;

parameters  beta         ${\beta}$       (long_name='discount factor')
            rho_a        ${\rho_a}$      (long_name='autocorrelation technology shock')
            rho_nu       ${\rho_{\nu}}$  (long_name='autocorrelation monetary policy shock')
            sigma        ${\sigma}$      (long_name='inverse EIS')
            varphi       ${\varphi}$     (long_name='inverse Frisch elasticity')
            phi_pi       ${\phi_{\pi}}$  (long_name='inflation feedback Taylor Rule')
            phi_y        ${\phi_{y}}$    (long_name='output feedback Taylor Rule')
            theta        ${\theta}$      (long_name='Calvo parameter')
            rho          ${\rho}$        (long_name='-log(beta)')
;

// Parameter values from Gali textbook p. 67-75
sigma  = 2;
varphi = 2;
phi_pi = 1.5;
phi_y  = 0.125;
theta  = 3/4;
rho_nu = 0.5;
rho_a  = 0.9;
beta   = 0.99;
rho    = -log(beta);

model(linear);
    #psi_n_ya = (1 + varphi) / (sigma + varphi);
    #kappa    = (1 - theta) * (1 - beta * theta) / theta * (sigma + varphi);

    [name='New Keynesian Phillips Curve eq. (22)']
    pi = beta*pi(+1) + kappa*y_gap;

    [name='Dynamic IS Curve eq. (23)']
    y_gap = y_gap(+1) - 1/sigma*(i - pi(+1) - r_nat);

    [name='Interest Rate Rule eq. (26)']
    i = phi_pi*pi + phi_y*y_gap + nu;

    [name='Definition natural rate of interest eq. (24)']
    r_nat = -sigma*psi_n_ya*(1 - rho_a)*a;

    [name='Output gap and output']
    y_gap = y - psi_n_ya*a;

    [name='Natural output']
    y_nat = y - y_gap;

    [name='Monetary policy shock']
    nu = rho_nu*nu(-1) + eps_nu;

    [name='TFP shock']
    a = rho_a*a(-1) + eps_a;

    [name='Measurement equation for GDP']
    gdp = y;

    [name='Measurement equation for inflation']
    infl = pi;

    [name='Measurement equation for nominal interest rate']
    irate = i;
end;

resid;
steady;
check;

varobs gdp infl irate;

matched_moments;
gdp^2;
infl^2;
irate^2;
end;

estimated_params;
stderr eps_a,  0.007, 0.0001, 0.05;
stderr eps_nu, 0.009, 0.0001, 0.05;
phi_pi,        1.5,   1.01,   2.5;
end;

method_of_moments(
    mom_method = SMM,
    order = 1,
    simulation_multiple = 100,
    datafile = 'data_smm.mat',
    weighting_matrix = ['IDENTITY_MATRIX'],
    mode_compute = 4,
    prefilter = 1
);

stoch_simul(order=1, irf=20, nograph) y_gap pi i y gdp infl irate;