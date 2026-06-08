%
% Status : main Dynare file
%
% Warning : this file is generated automatically by Dynare
%           from model file (.mod)

clearvars -global
clear_persistent_variables(fileparts(which('dynare')), false)
tic0 = tic;
% Define global variables.
global M_ options_ oo_ estim_params_ bayestopt_ dataset_ dataset_info estimation_info
options_ = [];
M_.fname = 'basic_nk_dsge_beginning';
M_.dynare_version = '6.5';
oo_.dynare_version = '6.5';
options_.dynare_version = '6.5';
%
% Some global variables initialization
%
global_initialization;
M_.exo_names = cell(2,1);
M_.exo_names_tex = cell(2,1);
M_.exo_names_long = cell(2,1);
M_.exo_names(1) = {'eps_a'};
M_.exo_names_tex(1) = {'{\varepsilon_a}'};
M_.exo_names_long(1) = {'technology shock'};
M_.exo_names(2) = {'eps_nu'};
M_.exo_names_tex(2) = {'{\varepsilon_\nu}'};
M_.exo_names_long(2) = {'monetary policy shock'};
M_.endo_names = cell(8,1);
M_.endo_names_tex = cell(8,1);
M_.endo_names_long = cell(8,1);
M_.endo_names(1) = {'pi'};
M_.endo_names_tex(1) = {'{\pi}'};
M_.endo_names_long(1) = {'inflation'};
M_.endo_names(2) = {'y_gap'};
M_.endo_names_tex(2) = {'{\tilde y}'};
M_.endo_names_long(2) = {'output gap'};
M_.endo_names(3) = {'y'};
M_.endo_names_tex(3) = {'{y}'};
M_.endo_names_long(3) = {'output'};
M_.endo_names(4) = {'y_nat'};
M_.endo_names_tex(4) = {'{y^n}'};
M_.endo_names_long(4) = {'natural output'};
M_.endo_names(5) = {'r_nat'};
M_.endo_names_tex(5) = {'{r^{nat}}'};
M_.endo_names_long(5) = {'natural interest rate'};
M_.endo_names(6) = {'i'};
M_.endo_names_tex(6) = {'{i}'};
M_.endo_names_long(6) = {'nominal interest rate'};
M_.endo_names(7) = {'a'};
M_.endo_names_tex(7) = {'{a}'};
M_.endo_names_long(7) = {'technology shock'};
M_.endo_names(8) = {'nu'};
M_.endo_names_tex(8) = {'{\nu}'};
M_.endo_names_long(8) = {'monetary policy shock'};
M_.endo_partitions = struct();
M_.param_names = cell(9,1);
M_.param_names_tex = cell(9,1);
M_.param_names_long = cell(9,1);
M_.param_names(1) = {'beta'};
M_.param_names_tex(1) = {'{\beta}'};
M_.param_names_long(1) = {'beta'};
M_.param_names(2) = {'rho_a'};
M_.param_names_tex(2) = {'{\rho_a}'};
M_.param_names_long(2) = {'rho_a'};
M_.param_names(3) = {'rho_nu'};
M_.param_names_tex(3) = {'{\rho_{\nu}}'};
M_.param_names_long(3) = {'rho_nu'};
M_.param_names(4) = {'sigma'};
M_.param_names_tex(4) = {'{\sigma}'};
M_.param_names_long(4) = {'sigma'};
M_.param_names(5) = {'varphi'};
M_.param_names_tex(5) = {'{\varphi}'};
M_.param_names_long(5) = {'varphi'};
M_.param_names(6) = {'phi_pi'};
M_.param_names_tex(6) = {'{\phi_{\pi}}'};
M_.param_names_long(6) = {'phi_pi'};
M_.param_names(7) = {'phi_y'};
M_.param_names_tex(7) = {'{\phi_{y}}'};
M_.param_names_long(7) = {'phi_y'};
M_.param_names(8) = {'theta'};
M_.param_names_tex(8) = {'{\theta}'};
M_.param_names_long(8) = {'theta'};
M_.param_names(9) = {'rho'};
M_.param_names_tex(9) = {'{\rho}'};
M_.param_names_long(9) = {'rho'};
M_.param_partitions = struct();
M_.exo_det_nbr = 0;
M_.exo_nbr = 2;
M_.endo_nbr = 8;
M_.param_nbr = 9;
M_.orig_endo_nbr = 8;
M_.aux_vars = [];
M_.Sigma_e = zeros(2, 2);
M_.Correlation_matrix = eye(2, 2);
M_.H = 0;
M_.Correlation_matrix_ME = 1;
M_.sigma_e_is_diagonal = true;
M_.det_shocks = [];
M_.surprise_shocks = [];
M_.learnt_shocks = [];
M_.learnt_endval = [];
M_.heteroskedastic_shocks.Qvalue_orig = [];
M_.heteroskedastic_shocks.Qscale_orig = [];
M_.matched_irfs = {};
M_.matched_irfs_weights = {};
options_.linear = true;
options_.block = false;
options_.bytecode = false;
options_.use_dll = false;
options_.ramsey_policy = false;
options_.discretionary_policy = false;
M_.nonzero_hessian_eqs = [];
M_.hessian_eq_zero = isempty(M_.nonzero_hessian_eqs);
M_.eq_nbr = 8;
M_.ramsey_orig_eq_nbr = 0;
M_.ramsey_orig_endo_nbr = 0;
M_.set_auxiliary_variables = exist(['./+' M_.fname '/set_auxiliary_variables.m'], 'file') == 2;
M_.epilogue_names = {};
M_.epilogue_var_list_ = {};
M_.orig_maximum_endo_lag = 1;
M_.orig_maximum_endo_lead = 1;
M_.orig_maximum_exo_lag = 0;
M_.orig_maximum_exo_lead = 0;
M_.orig_maximum_exo_det_lag = 0;
M_.orig_maximum_exo_det_lead = 0;
M_.orig_maximum_lag = 1;
M_.orig_maximum_lead = 1;
M_.orig_maximum_lag_with_diffs_expanded = 1;
M_.lead_lag_incidence = [
 0 3 11;
 0 4 12;
 0 5 0;
 0 6 0;
 0 7 0;
 0 8 0;
 1 9 0;
 2 10 0;]';
M_.nstatic = 4;
M_.nfwrd   = 2;
M_.npred   = 2;
M_.nboth   = 0;
M_.nsfwrd   = 2;
M_.nspred   = 2;
M_.ndynamic   = 4;
M_.dynamic_tmp_nbr = [0; 0; 0; 0; ];
M_.equations_tags = {
  1 , 'name' , 'NKPC' ;
  2 , 'name' , 'Dynamic IS equation' ;
  3 , 'name' , 'Natural interest rate' ;
  4 , 'name' , 'Taylor rule' ;
  5 , 'name' , 'Technology shock' ;
  6 , 'name' , 'Monetary policy shock' ;
  7 , 'name' , 'Natural output' ;
  8 , 'name' , 'Output identity' ;
};
M_.mapping.pi.eqidx = [1 2 4 ];
M_.mapping.y_gap.eqidx = [1 2 4 8 ];
M_.mapping.y.eqidx = [8 ];
M_.mapping.y_nat.eqidx = [7 8 ];
M_.mapping.r_nat.eqidx = [2 3 ];
M_.mapping.i.eqidx = [2 4 ];
M_.mapping.a.eqidx = [3 5 7 ];
M_.mapping.nu.eqidx = [4 6 ];
M_.mapping.eps_a.eqidx = [5 ];
M_.mapping.eps_nu.eqidx = [6 ];
M_.static_and_dynamic_models_differ = false;
M_.has_external_function = false;
M_.block_structure.time_recursive = false;
M_.block_structure.block(1).Simulation_Type = 1;
M_.block_structure.block(1).endo_nbr = 4;
M_.block_structure.block(1).mfs = 4;
M_.block_structure.block(1).equation = [ 5 6 7 3];
M_.block_structure.block(1).variable = [ 7 8 4 5];
M_.block_structure.block(1).is_linear = true;
M_.block_structure.block(1).NNZDerivatives = 8;
M_.block_structure.block(1).bytecode_jacob_cols_to_sparse = [1 2 5 6 7 8 ];
M_.block_structure.block(2).Simulation_Type = 7;
M_.block_structure.block(2).endo_nbr = 3;
M_.block_structure.block(2).mfs = 2;
M_.block_structure.block(2).equation = [ 4 1 2];
M_.block_structure.block(2).variable = [ 6 1 2];
M_.block_structure.block(2).is_linear = true;
M_.block_structure.block(2).NNZDerivatives = 8;
M_.block_structure.block(2).bytecode_jacob_cols_to_sparse = [0 1 2 0 0 ];
M_.block_structure.block(3).Simulation_Type = 1;
M_.block_structure.block(3).endo_nbr = 1;
M_.block_structure.block(3).mfs = 1;
M_.block_structure.block(3).equation = [ 8];
M_.block_structure.block(3).variable = [ 3];
M_.block_structure.block(3).is_linear = true;
M_.block_structure.block(3).NNZDerivatives = 1;
M_.block_structure.block(3).bytecode_jacob_cols_to_sparse = [2 ];
M_.block_structure.block(1).g1_sparse_rowval = int32([]);
M_.block_structure.block(1).g1_sparse_colval = int32([]);
M_.block_structure.block(1).g1_sparse_colptr = int32([]);
M_.block_structure.block(2).g1_sparse_rowval = int32([1 2 1 2 ]);
M_.block_structure.block(2).g1_sparse_colval = int32([1 1 2 2 ]);
M_.block_structure.block(2).g1_sparse_colptr = int32([1 3 5 ]);
M_.block_structure.block(3).g1_sparse_rowval = int32([]);
M_.block_structure.block(3).g1_sparse_colval = int32([]);
M_.block_structure.block(3).g1_sparse_colptr = int32([]);
M_.block_structure.variable_reordered = [ 7 8 4 5 6 1 2 3];
M_.block_structure.equation_reordered = [ 5 6 7 3 4 1 2 8];
M_.block_structure.incidence(1).lead_lag = -1;
M_.block_structure.incidence(1).sparse_IM = [
 5 7;
 6 8;
];
M_.block_structure.incidence(2).lead_lag = 0;
M_.block_structure.incidence(2).sparse_IM = [
 1 1;
 1 2;
 2 2;
 2 5;
 2 6;
 3 5;
 3 7;
 4 1;
 4 2;
 4 6;
 4 8;
 5 7;
 6 8;
 7 4;
 7 7;
 8 2;
 8 3;
 8 4;
];
M_.block_structure.incidence(3).lead_lag = 1;
M_.block_structure.incidence(3).sparse_IM = [
 1 1;
 2 1;
 2 2;
];
M_.block_structure.dyn_tmp_nbr = 0;
M_.state_var = [7 8 ];
M_.maximum_lag = 1;
M_.maximum_lead = 1;
M_.maximum_endo_lag = 1;
M_.maximum_endo_lead = 1;
oo_.steady_state = zeros(8, 1);
M_.maximum_exo_lag = 0;
M_.maximum_exo_lead = 0;
oo_.exo_steady_state = zeros(2, 1);
M_.params = NaN(9, 1);
M_.endo_trends = struct('deflator', cell(8, 1), 'log_deflator', cell(8, 1), 'growth_factor', cell(8, 1), 'log_growth_factor', cell(8, 1));
M_.NNZDerivatives = [25; 0; -1; ];
M_.dynamic_g1_sparse_rowval = int32([5 6 1 4 1 2 4 8 8 7 8 2 3 2 4 3 5 7 4 6 1 2 2 5 6 ]);
M_.dynamic_g1_sparse_colval = int32([7 8 9 9 10 10 10 10 11 12 12 13 13 14 14 15 15 15 16 16 17 17 18 25 26 ]);
M_.dynamic_g1_sparse_colptr = int32([1 1 1 1 1 1 1 2 3 5 9 10 12 14 16 19 21 23 24 24 24 24 24 24 24 25 26 ]);
M_.dynamic_g2_sparse_indices = int32([]);
M_.lhs = {
'pi'; 
'y_gap'; 
'r_nat'; 
'i'; 
'a'; 
'nu'; 
'y_nat'; 
'y'; 
};
M_.static_tmp_nbr = [0; 0; 0; 0; ];
M_.block_structure_stat.block(1).Simulation_Type = 3;
M_.block_structure_stat.block(1).endo_nbr = 1;
M_.block_structure_stat.block(1).mfs = 1;
M_.block_structure_stat.block(1).equation = [ 5];
M_.block_structure_stat.block(1).variable = [ 7];
M_.block_structure_stat.block(2).Simulation_Type = 3;
M_.block_structure_stat.block(2).endo_nbr = 1;
M_.block_structure_stat.block(2).mfs = 1;
M_.block_structure_stat.block(2).equation = [ 6];
M_.block_structure_stat.block(2).variable = [ 8];
M_.block_structure_stat.block(3).Simulation_Type = 1;
M_.block_structure_stat.block(3).endo_nbr = 2;
M_.block_structure_stat.block(3).mfs = 2;
M_.block_structure_stat.block(3).equation = [ 7 3];
M_.block_structure_stat.block(3).variable = [ 4 5];
M_.block_structure_stat.block(4).Simulation_Type = 6;
M_.block_structure_stat.block(4).endo_nbr = 3;
M_.block_structure_stat.block(4).mfs = 3;
M_.block_structure_stat.block(4).equation = [ 1 2 4];
M_.block_structure_stat.block(4).variable = [ 2 6 1];
M_.block_structure_stat.block(5).Simulation_Type = 1;
M_.block_structure_stat.block(5).endo_nbr = 1;
M_.block_structure_stat.block(5).mfs = 1;
M_.block_structure_stat.block(5).equation = [ 8];
M_.block_structure_stat.block(5).variable = [ 3];
M_.block_structure_stat.variable_reordered = [ 7 8 4 5 2 6 1 3];
M_.block_structure_stat.equation_reordered = [ 5 6 7 3 1 2 4 8];
M_.block_structure_stat.incidence.sparse_IM = [
 1 1;
 1 2;
 2 1;
 2 5;
 2 6;
 3 5;
 3 7;
 4 1;
 4 2;
 4 6;
 4 8;
 5 7;
 6 8;
 7 4;
 7 7;
 8 2;
 8 3;
 8 4;
];
M_.block_structure_stat.tmp_nbr = 0;
M_.block_structure_stat.block(1).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(3).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(3).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(4).g1_sparse_rowval = int32([1 3 2 3 1 2 3 ]);
M_.block_structure_stat.block(4).g1_sparse_colval = int32([1 1 2 2 3 3 3 ]);
M_.block_structure_stat.block(4).g1_sparse_colptr = int32([1 3 5 8 ]);
M_.block_structure_stat.block(5).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(5).g1_sparse_colptr = int32([]);
M_.static_g1_sparse_rowval = int32([1 2 4 1 4 8 8 7 8 2 3 2 4 3 5 7 4 6 ]);
M_.static_g1_sparse_colval = int32([1 1 1 2 2 2 3 4 4 5 5 6 6 7 7 7 8 8 ]);
M_.static_g1_sparse_colptr = int32([1 4 7 8 10 12 14 17 19 ]);
M_.params(4) = 2;
sigma = M_.params(4);
M_.params(5) = 2;
varphi = M_.params(5);
M_.params(6) = 1.5;
phi_pi = M_.params(6);
M_.params(7) = 0.125;
phi_y = M_.params(7);
M_.params(8) = 0.75;
theta = M_.params(8);
M_.params(3) = 0.5;
rho_nu = M_.params(3);
M_.params(2) = 0.9;
rho_a = M_.params(2);
M_.params(1) = 0.99;
beta = M_.params(1);
M_.params(9) = (-log(M_.params(1)));
rho = M_.params(9);
options_resid_ = struct();
display_static_residuals(M_, options_, oo_, options_resid_);
steady;
oo_.dr.eigval = check(M_,options_,oo_);
%
% SHOCKS instructions
%
M_.exo_det_length = 0;
M_.Sigma_e(1, 1) = 1;
M_.Sigma_e(2, 2) = 0.0625;
options_.irf = 20;
options_.order = 1;
var_list_ = {'y'};
[info, oo_, options_, M_] = stoch_simul(M_, options_, oo_, var_list_);
set_param_value("sigma", 1.8);
options_.irf = 20;
options_.order = 1;
var_list_ = {'y'};
[info, oo_, options_, M_] = stoch_simul(M_, options_, oo_, var_list_);


oo_.time = toc(tic0);
disp(['Total computing time : ' dynsec2hms(oo_.time) ]);
if ~exist([M_.dname filesep 'Output'],'dir')
    mkdir(M_.dname,'Output');
end
save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'oo_', 'M_', 'options_');
if exist('estim_params_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'estim_params_', '-append');
end
if exist('bayestopt_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'bayestopt_', '-append');
end
if exist('dataset_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'dataset_', '-append');
end
if exist('estimation_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'estimation_info', '-append');
end
if exist('dataset_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'dataset_info', '-append');
end
if exist('oo_recursive_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'oo_recursive_', '-append');
end
if exist('options_mom_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'basic_nk_dsge_beginning_results.mat'], 'options_mom_', '-append');
end
if ~isempty(lastwarn)
  disp('Note: warning(s) encountered in MATLAB/Octave code')
end
