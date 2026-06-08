// Basic New Keynesian DSGE model

var pi          ${\pi}$                 (long_name='inflation')
    y_gap       ${\tilde y}$            (long_name='output gap')
    y           ${y}$                   (long_name='output')
    y_nat       ${y^n}$                 (long_name='natural output')
    r_nat       ${r^{nat}}$             (long_name='natural interest rate')
    i           ${i}$                   (long_name='nominal interest rate')
    a           ${a}$                   (long_name='technology shock')
    nu          ${\nu}$                 (long_name='monetary policy shock')
;

varexo eps_a    ${\varepsilon_a}$       (long_name='technology shock')
       eps_nu   ${\varepsilon_\nu}$     (long_name='monetary policy shock')
;

parameters beta         ${\beta}$       
           rho_a        ${\rho_a}$      
           rho_nu       ${\rho_{\nu}}$  
           sigma        ${\sigma}$      
           varphi       ${\varphi}$     
           phi_pi       ${\phi_{\pi}}$  
           phi_y        ${\phi_{y}}$    
           theta        ${\theta}$      
           rho          ${\rho}$        
;

// Parameter values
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

    #psi_n_ya = (1 + varphi)/(sigma + varphi);
    #kappa    = (1 - theta)*(1 - beta*theta)/theta*(sigma + varphi);

    [name='NKPC']
    pi = beta*pi(+1) + kappa*y_gap;

    [name='Dynamic IS equation']
    y_gap = y_gap(+1) - (1/sigma)*(i - pi(+1) - r_nat);

    [name='Natural interest rate']
    r_nat = rho - sigma*(1 - rho_a)*psi_n_ya*a;

    [name='Taylor rule']
    i = rho + phi_pi*pi + phi_y*y_gap + nu;

    [name='Technology shock']
    a = rho_a*a(-1) + eps_a;

    [name='Monetary policy shock']
    nu = rho_nu*nu(-1) + eps_nu;

    [name='Natural output']
    y_nat = psi_n_ya*a;

    [name='Output identity']
    y = y_nat + y_gap;

end;

resid;
steady;
check;

shocks;
    var eps_a  = 1^2;
    var eps_nu = 0.25^2;
end;

stoch_simul(order=1, irf=20) y;

// MATLAB command to modify a parameter
set_param_value("sigma", 1.8);
// Re-calling the simulation engine
stoch_simul(order=1, irf=20) y;

