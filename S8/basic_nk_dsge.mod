// Basic New Keynesian DSGE model

// Declarations
var pi          ${\pi}$                 (long_name='inflation')
    y_gap       ${ytilde}$              (long_name='output gap')
    y           ${y}$                   (long_name='output')
    y_nat       ${y^n}$                 (long_name='natural output')
    r_nat       ${r^{nat}}$             (long_name='natural interest rate')
    i           ${i}$                   (long_name='nominal interest rate')
    a           ${a}$                   (long_name='AR(1) technology shock process')
    nu          ${\nu}$                 (long_name='monetary policy shock')
;   

varexo  eps_a       ${\varepsilon_a}$       (long_name='technology shock')
        eps_nu  ${\varepsilon_\nu}$     (long_name='monetary policy shock')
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


% Parameter values from Gali textbook p. 67-75
sigma = 2;          %p. 67
varphi=2;           %p. 67, Frisch elasticity of 0.2
phi_pi = 1.5;       %p. 68 
phi_y  = 0.125;     %p. 68 (5/4)
theta=3/4;          %p. 67
rho_nu =0.5;        %p. 68
rho_a  = 0.9;       %p. 72
beta  = 0.99;       %p. 67
rho = -log(beta);

model(linear); 
    //Composite parameters
    #psi_n_ya=(1+varphi)/(sigma+varphi);                       %defined on page 62
    #kappa=(1-theta)*(1-beta*theta)/theta*(sigma+varphi);      %defined on page 63 (including labor share alpha in original model)
    
    [name='New Keynesian Phillips Curve eq. (22)']
    pi=beta*pi(+1)+kappa*y_gap;
    
    [name='Dynamic IS Curve eq. (23)']
    y_gap=y_gap(+1) - 1/sigma*(i-pi(+1)-r_nat);

    [name='Interest Rate Rule eq. (26)']
    i=phi_pi*pi+phi_y*y_gap+nu;   

    [name='Definition natural rate of interest eq. (24)']
    r_nat=-sigma*psi_n_ya*(1-rho_a)*a;

    [name='Output gap and output']
    y_gap = y - psi_n_ya * a;

    [name='Natural output']
    y_nat = y - y_gap;

    [name='Monetary policy shock']
    nu=rho_nu*nu(-1)+eps_nu;

    [name='TFP shock']
    a=rho_a*a(-1)+eps_a;

end;

%  steady states: all 0 due to linear model
resid;
steady;
check;

% generate IRFs
shocks;    
    var eps_a  = 1^2;    // 1% technology shock
    var eps_nu = 0.25^2; // 1% annualized monetary policy shock
end;

// 1. simulation: default (Dovish)
set_param_value('phi_pi', 1.5);
stoch_simul(order=1, irf=20, nograph) y_gap pi i y;
irf_low = oo_.irfs;

// 2. simulation: : tight (Hawkish)
set_param_value('phi_pi', 2.5);
stoch_simul(order=1, irf=20, nograph) y_gap pi i y;
irf_high = oo_.irfs;

// Graph (monetary policy shock)
figure('Name', 'Policy Parameter Comparison');
subplot(3,1,1);
plot(irf_low.y_gap_eps_nu, 'b', 'LineWidth', 2); hold on;
plot(irf_high.y_gap_eps_nu, 'r--', 'LineWidth', 2);
title('Output Gap ($y_{gap}$)', 'Interpreter', 'latex');
legend('\phi_{\pi}=1.5', '\phi_{\pi}=2.5');

subplot(3,1,2);
plot(irf_low.pi_eps_nu, 'b', 'LineWidth', 2); hold on;
plot(irf_high.pi_eps_nu, 'r--', 'LineWidth', 2);
title('Inflation ($\pi$)', 'Interpreter', 'latex');

subplot(3,1,3);
plot(irf_low.i_eps_nu, 'b', 'LineWidth', 2); hold on;
plot(irf_high.i_eps_nu, 'r--', 'LineWidth', 2);
title('Nominal Interest Rate ($i$)', 'Interpreter', 'latex');


// Graph (technology shock - eps_a)
figure('Name', 'Policy Parameter Comparison: the Impact of a technology shock');
subplot(2,2,1);
plot(irf_low.y_gap_eps_a, 'b', 'LineWidth', 2); hold on;
plot(irf_high.y_gap_eps_a, 'r--', 'LineWidth', 2);
title('Output Gap ($y_{gap}$)', 'Interpreter', 'latex');
legend('\phi_{\pi}=1.5', '\phi_{\pi}=2.5');

subplot(2,2,2);
plot(irf_low.pi_eps_a, 'b', 'LineWidth', 2); hold on;
plot(irf_high.pi_eps_a, 'r--', 'LineWidth', 2);
title('Inflation ($\pi$)', 'Interpreter', 'latex');

subplot(2,2,3);
plot(irf_low.i_eps_a, 'b', 'LineWidth', 2); hold on;
plot(irf_high.i_eps_a, 'r--', 'LineWidth', 2);
title('Nominal Interest Rate ($i$)', 'Interpreter', 'latex');

subplot(2,2,4);
plot(irf_low.y_eps_a, 'b', 'LineWidth', 2); hold on;
plot(irf_high.y_eps_a, 'r--', 'LineWidth', 2);
title('Output ($y$)', 'Interpreter', 'latex');
