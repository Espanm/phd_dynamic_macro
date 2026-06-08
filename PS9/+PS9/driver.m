%
% Status : main Dynare file
%
% Warning : this file is generated automatically by Dynare
%           from model file (.mod)

tic0 = tic;
% Define global variables.
global M_ options_ oo_ estim_params_ bayestopt_ dataset_ dataset_info estimation_info
options_ = [];
M_.fname = 'PS9';
M_.dynare_version = '6.5';
oo_.dynare_version = '6.5';
options_.dynare_version = '6.5';
%
% Some global variables initialization
%
global_initialization;
M_.exo_names = cell(4,1);
M_.exo_names_tex = cell(4,1);
M_.exo_names_long = cell(4,1);
M_.exo_names(1) = {'eps_a'};
M_.exo_names_tex(1) = {'eps\_a'};
M_.exo_names_long(1) = {'eps_a'};
M_.exo_names(2) = {'eps_d'};
M_.exo_names_tex(2) = {'eps\_d'};
M_.exo_names_long(2) = {'eps_d'};
M_.exo_names(3) = {'eps_v'};
M_.exo_names_tex(3) = {'eps\_v'};
M_.exo_names_long(3) = {'eps_v'};
M_.exo_names(4) = {'eps_u'};
M_.exo_names_tex(4) = {'eps\_u'};
M_.exo_names_long(4) = {'eps_u'};
M_.endo_names = cell(12,1);
M_.endo_names_tex = cell(12,1);
M_.endo_names_long = cell(12,1);
M_.endo_names(1) = {'y'};
M_.endo_names_tex(1) = {'y'};
M_.endo_names_long(1) = {'y'};
M_.endo_names(2) = {'pi'};
M_.endo_names_tex(2) = {'pi'};
M_.endo_names_long(2) = {'pi'};
M_.endo_names(3) = {'pi_w'};
M_.endo_names_tex(3) = {'pi\_w'};
M_.endo_names_long(3) = {'pi_w'};
M_.endo_names(4) = {'i'};
M_.endo_names_tex(4) = {'i'};
M_.endo_names_long(4) = {'i'};
M_.endo_names(5) = {'y_gap'};
M_.endo_names_tex(5) = {'y\_gap'};
M_.endo_names_long(5) = {'y_gap'};
M_.endo_names(6) = {'rn'};
M_.endo_names_tex(6) = {'rn'};
M_.endo_names_long(6) = {'rn'};
M_.endo_names(7) = {'y_nat'};
M_.endo_names_tex(7) = {'y\_nat'};
M_.endo_names_long(7) = {'y_nat'};
M_.endo_names(8) = {'a'};
M_.endo_names_tex(8) = {'a'};
M_.endo_names_long(8) = {'a'};
M_.endo_names(9) = {'d'};
M_.endo_names_tex(9) = {'d'};
M_.endo_names_long(9) = {'d'};
M_.endo_names(10) = {'n'};
M_.endo_names_tex(10) = {'n'};
M_.endo_names_long(10) = {'n'};
M_.endo_names(11) = {'omega'};
M_.endo_names_tex(11) = {'omega'};
M_.endo_names_long(11) = {'omega'};
M_.endo_names(12) = {'u'};
M_.endo_names_tex(12) = {'u'};
M_.endo_names_long(12) = {'u'};
M_.endo_partitions = struct();
M_.param_names = cell(12,1);
M_.param_names_tex = cell(12,1);
M_.param_names_long = cell(12,1);
M_.param_names(1) = {'beta'};
M_.param_names_tex(1) = {'beta'};
M_.param_names_long(1) = {'beta'};
M_.param_names(2) = {'epsilon_w'};
M_.param_names_tex(2) = {'epsilon\_w'};
M_.param_names_long(2) = {'epsilon_w'};
M_.param_names(3) = {'sigma'};
M_.param_names_tex(3) = {'sigma'};
M_.param_names_long(3) = {'sigma'};
M_.param_names(4) = {'phi'};
M_.param_names_tex(4) = {'phi'};
M_.param_names_long(4) = {'phi'};
M_.param_names(5) = {'theta'};
M_.param_names_tex(5) = {'theta'};
M_.param_names_long(5) = {'theta'};
M_.param_names(6) = {'theta_w'};
M_.param_names_tex(6) = {'theta\_w'};
M_.param_names_long(6) = {'theta_w'};
M_.param_names(7) = {'phi_y'};
M_.param_names_tex(7) = {'phi\_y'};
M_.param_names_long(7) = {'phi_y'};
M_.param_names(8) = {'phi_pi'};
M_.param_names_tex(8) = {'phi\_pi'};
M_.param_names_long(8) = {'phi_pi'};
M_.param_names(9) = {'rho_i'};
M_.param_names_tex(9) = {'rho\_i'};
M_.param_names_long(9) = {'rho_i'};
M_.param_names(10) = {'rho_a'};
M_.param_names_tex(10) = {'rho\_a'};
M_.param_names_long(10) = {'rho_a'};
M_.param_names(11) = {'rho_d'};
M_.param_names_tex(11) = {'rho\_d'};
M_.param_names_long(11) = {'rho_d'};
M_.param_names(12) = {'rho_u'};
M_.param_names_tex(12) = {'rho\_u'};
M_.param_names_long(12) = {'rho_u'};
M_.param_partitions = struct();
M_.exo_det_nbr = 0;
M_.exo_nbr = 4;
M_.endo_nbr = 12;
M_.param_nbr = 12;
M_.orig_endo_nbr = 12;
M_.aux_vars = [];
options_.varobs = cell(4, 1);
options_.varobs(1)  = {'y'};
options_.varobs(2)  = {'pi'};
options_.varobs(3)  = {'pi_w'};
options_.varobs(4)  = {'i'};
options_.varobs_id = [ 1 2 3 4  ];
M_.Sigma_e = zeros(4, 4);
M_.Correlation_matrix = eye(4, 4);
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
M_.eq_nbr = 12;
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
 0 6 0;
 0 7 18;
 0 8 19;
 1 9 0;
 0 10 20;
 0 11 0;
 0 12 0;
 2 13 0;
 3 14 0;
 0 15 0;
 4 16 0;
 5 17 0;]';
M_.nstatic = 4;
M_.nfwrd   = 3;
M_.npred   = 5;
M_.nboth   = 0;
M_.nsfwrd   = 3;
M_.nspred   = 5;
M_.ndynamic   = 8;
M_.dynamic_tmp_nbr = [2; 0; 0; 0; ];
M_.equations_tags = {
  1 , 'name' , 'pi' ;
  2 , 'name' , 'pi_w' ;
  3 , 'name' , 'y_gap' ;
  4 , 'name' , 'rn' ;
  5 , 'name' , 'i' ;
  6 , 'name' , 'y_nat' ;
  7 , 'name' , '7' ;
  8 , 'name' , 'a' ;
  9 , 'name' , 'd' ;
  10 , 'name' , 'omega' ;
  11 , 'name' , 'u' ;
  12 , 'name' , 'y' ;
};
M_.mapping.y.eqidx = [1 2 7 12 ];
M_.mapping.pi.eqidx = [1 3 5 10 ];
M_.mapping.pi_w.eqidx = [2 10 ];
M_.mapping.i.eqidx = [3 5 ];
M_.mapping.y_gap.eqidx = [1 3 5 7 ];
M_.mapping.rn.eqidx = [3 4 ];
M_.mapping.y_nat.eqidx = [6 7 ];
M_.mapping.a.eqidx = [4 6 8 12 ];
M_.mapping.d.eqidx = [3 9 ];
M_.mapping.n.eqidx = [1 2 12 ];
M_.mapping.omega.eqidx = [1 2 10 ];
M_.mapping.u.eqidx = [2 11 ];
M_.mapping.eps_a.eqidx = [8 ];
M_.mapping.eps_d.eqidx = [9 ];
M_.mapping.eps_v.eqidx = [5 ];
M_.mapping.eps_u.eqidx = [11 ];
M_.static_and_dynamic_models_differ = false;
M_.has_external_function = false;
M_.block_structure.time_recursive = false;
M_.block_structure.block(1).Simulation_Type = 1;
M_.block_structure.block(1).endo_nbr = 5;
M_.block_structure.block(1).mfs = 5;
M_.block_structure.block(1).equation = [ 8 9 11 4 6];
M_.block_structure.block(1).variable = [ 8 9 12 6 7];
M_.block_structure.block(1).is_linear = true;
M_.block_structure.block(1).NNZDerivatives = 10;
M_.block_structure.block(1).bytecode_jacob_cols_to_sparse = [1 2 3 6 7 8 9 10 ];
M_.block_structure.block(2).Simulation_Type = 8;
M_.block_structure.block(2).endo_nbr = 7;
M_.block_structure.block(2).mfs = 7;
M_.block_structure.block(2).equation = [ 7 12 5 10 1 2 3];
M_.block_structure.block(2).variable = [ 1 10 4 11 2 3 5];
M_.block_structure.block(2).is_linear = true;
M_.block_structure.block(2).NNZDerivatives = 27;
M_.block_structure.block(2).bytecode_jacob_cols_to_sparse = [3 4 8 9 10 11 12 13 14 19 20 21 ];
M_.block_structure.block(1).g1_sparse_rowval = int32([]);
M_.block_structure.block(1).g1_sparse_colval = int32([]);
M_.block_structure.block(1).g1_sparse_colptr = int32([]);
M_.block_structure.block(2).g1_sparse_rowval = int32([3 4 1 2 5 6 2 5 6 3 7 4 5 6 3 4 5 4 6 1 3 5 7 5 7 6 7 ]);
M_.block_structure.block(2).g1_sparse_colval = int32([3 4 8 8 8 8 9 9 9 10 10 11 11 11 12 12 12 13 13 14 14 14 14 19 19 20 21 ]);
M_.block_structure.block(2).g1_sparse_colptr = int32([1 1 1 2 3 3 3 3 7 10 12 15 18 20 24 24 24 24 24 26 27 28 ]);
M_.block_structure.variable_reordered = [ 8 9 12 6 7 1 10 4 11 2 3 5];
M_.block_structure.equation_reordered = [ 8 9 11 4 6 7 12 5 10 1 2 3];
M_.block_structure.incidence(1).lead_lag = -1;
M_.block_structure.incidence(1).sparse_IM = [
 5 4;
 8 8;
 9 9;
 10 11;
 11 12;
];
M_.block_structure.incidence(2).lead_lag = 0;
M_.block_structure.incidence(2).sparse_IM = [
 1 1;
 1 2;
 1 5;
 1 10;
 1 11;
 2 1;
 2 3;
 2 10;
 2 11;
 2 12;
 3 4;
 3 5;
 3 6;
 3 9;
 4 6;
 4 8;
 5 2;
 5 4;
 5 5;
 6 7;
 6 8;
 7 1;
 7 5;
 7 7;
 8 8;
 9 9;
 10 2;
 10 3;
 10 11;
 11 12;
 12 1;
 12 8;
 12 10;
];
M_.block_structure.incidence(3).lead_lag = 1;
M_.block_structure.incidence(3).sparse_IM = [
 1 2;
 2 3;
 3 2;
 3 5;
];
M_.block_structure.dyn_tmp_nbr = 1;
M_.state_var = [8 9 12 4 11 ];
M_.maximum_lag = 1;
M_.maximum_lead = 1;
M_.maximum_endo_lag = 1;
M_.maximum_endo_lead = 1;
oo_.steady_state = zeros(12, 1);
M_.maximum_exo_lag = 0;
M_.maximum_exo_lead = 0;
oo_.exo_steady_state = zeros(4, 1);
M_.params = NaN(12, 1);
M_.endo_trends = struct('deflator', cell(12, 1), 'log_deflator', cell(12, 1), 'growth_factor', cell(12, 1), 'log_growth_factor', cell(12, 1));
M_.NNZDerivatives = [46; 0; -1; ];
M_.dynamic_g1_sparse_rowval = int32([5 8 9 10 11 1 2 7 12 1 5 10 2 10 3 5 1 3 5 7 3 4 6 7 4 6 8 12 3 9 1 2 12 1 2 10 2 11 1 3 2 3 8 9 5 11 ]);
M_.dynamic_g1_sparse_colval = int32([4 8 9 11 12 13 13 13 13 14 14 14 15 15 16 16 17 17 17 17 18 18 19 19 20 20 20 20 21 21 22 22 22 23 23 23 24 24 26 26 27 29 37 38 39 40 ]);
M_.dynamic_g1_sparse_colptr = int32([1 1 1 1 2 2 2 2 3 4 4 5 6 10 13 15 17 21 23 25 29 31 34 37 39 39 41 42 42 43 43 43 43 43 43 43 43 44 45 46 47 ]);
M_.dynamic_g2_sparse_indices = int32([]);
M_.lhs = {
'pi'; 
'pi_w'; 
'y_gap'; 
'rn'; 
'i'; 
'y_nat'; 
'y_gap'; 
'a'; 
'd'; 
'omega'; 
'u'; 
'y'; 
};
M_.static_tmp_nbr = [2; 0; 0; 0; ];
M_.block_structure_stat.block(1).Simulation_Type = 3;
M_.block_structure_stat.block(1).endo_nbr = 1;
M_.block_structure_stat.block(1).mfs = 1;
M_.block_structure_stat.block(1).equation = [ 8];
M_.block_structure_stat.block(1).variable = [ 8];
M_.block_structure_stat.block(2).Simulation_Type = 3;
M_.block_structure_stat.block(2).endo_nbr = 1;
M_.block_structure_stat.block(2).mfs = 1;
M_.block_structure_stat.block(2).equation = [ 9];
M_.block_structure_stat.block(2).variable = [ 9];
M_.block_structure_stat.block(3).Simulation_Type = 3;
M_.block_structure_stat.block(3).endo_nbr = 1;
M_.block_structure_stat.block(3).mfs = 1;
M_.block_structure_stat.block(3).equation = [ 11];
M_.block_structure_stat.block(3).variable = [ 12];
M_.block_structure_stat.block(4).Simulation_Type = 1;
M_.block_structure_stat.block(4).endo_nbr = 2;
M_.block_structure_stat.block(4).mfs = 2;
M_.block_structure_stat.block(4).equation = [ 4 6];
M_.block_structure_stat.block(4).variable = [ 6 7];
M_.block_structure_stat.block(5).Simulation_Type = 6;
M_.block_structure_stat.block(5).endo_nbr = 7;
M_.block_structure_stat.block(5).mfs = 7;
M_.block_structure_stat.block(5).equation = [ 5 7 1 2 10 3 12];
M_.block_structure_stat.block(5).variable = [ 4 5 1 11 3 2 10];
M_.block_structure_stat.variable_reordered = [ 8 9 12 6 7 4 5 1 11 3 2 10];
M_.block_structure_stat.equation_reordered = [ 8 9 11 4 6 5 7 1 2 10 3 12];
M_.block_structure_stat.incidence.sparse_IM = [
 1 1;
 1 2;
 1 5;
 1 10;
 1 11;
 2 1;
 2 3;
 2 10;
 2 11;
 2 12;
 3 2;
 3 4;
 3 6;
 3 9;
 4 6;
 4 8;
 5 2;
 5 4;
 5 5;
 6 7;
 6 8;
 7 1;
 7 5;
 7 7;
 8 8;
 9 9;
 10 2;
 10 3;
 11 12;
 12 1;
 12 8;
 12 10;
];
M_.block_structure_stat.tmp_nbr = 1;
M_.block_structure_stat.block(1).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(1).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(3).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(3).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(3).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(4).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(4).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(4).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(5).g1_sparse_rowval = int32([1 6 1 2 3 2 3 4 7 3 4 4 5 1 3 5 6 3 4 7 ]);
M_.block_structure_stat.block(5).g1_sparse_colval = int32([1 1 2 2 2 3 3 3 3 4 4 5 5 6 6 6 6 7 7 7 ]);
M_.block_structure_stat.block(5).g1_sparse_colptr = int32([1 3 6 10 12 14 18 21 ]);
M_.static_g1_sparse_rowval = int32([1 2 7 12 1 3 5 10 2 10 3 5 1 5 7 3 4 6 7 4 6 8 12 3 9 1 2 12 1 2 2 11 ]);
M_.static_g1_sparse_colval = int32([1 1 1 1 2 2 2 2 3 3 4 4 5 5 5 6 6 7 7 8 8 8 8 9 9 10 10 10 11 11 12 12 ]);
M_.static_g1_sparse_colptr = int32([1 5 9 11 13 16 18 20 24 26 29 31 33 ]);
M_.params(1) = 0.99;
beta = M_.params(1);
M_.params(2) = 4;
epsilon_w = M_.params(2);
M_.params(3) = 1;
sigma = M_.params(3);
M_.params(4) = 1;
phi = M_.params(4);
M_.params(5) = 0.6666666666666666;
theta = M_.params(5);
M_.params(6) = 0.75;
theta_w = M_.params(6);
M_.params(8) = 1.5;
phi_pi = M_.params(8);
M_.params(7) = 0.125;
phi_y = M_.params(7);
M_.params(9) = 0.9;
rho_i = M_.params(9);
M_.params(10) = 0.9;
rho_a = M_.params(10);
M_.params(11) = 0.5;
rho_d = M_.params(11);
M_.params(12) = 0.5;
rho_u = M_.params(12);
steady;
oo_.dr.eigval = check(M_,options_,oo_);
%
% SHOCKS instructions
%
M_.exo_det_length = 0;
M_.Sigma_e(1, 1) = (0.01)^2;
M_.Sigma_e(2, 2) = (0.01)^2;
M_.Sigma_e(3, 3) = (0.01)^2;
M_.Sigma_e(4, 4) = (0.01)^2;
if isempty(estim_params_)
    estim_params_.var_exo = zeros(0, 10);
    estim_params_.var_endo = zeros(0, 10);
    estim_params_.corrx = zeros(0, 11);
    estim_params_.corrn = zeros(0, 11);
    estim_params_.param_vals = zeros(0, 10);
end
if ~isempty(find(estim_params_.param_vals(:,1)==3))
    error('Parameter sigma has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 3, NaN, (-Inf), Inf, 3, 2.00, 0.5, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==5))
    error('Parameter theta has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 5, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==6))
    error('Parameter theta_w has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 6, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==8))
    error('Parameter phi_pi has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 8, NaN, (-Inf), Inf, 3, 1.50, 0.5, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==9))
    error('Parameter rho_i has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 9, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==10))
    error('Parameter rho_a has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 10, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==11))
    error('Parameter rho_d has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 11, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.param_vals(:,1)==12))
    error('Parameter rho_u has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.param_vals = [estim_params_.param_vals; 12, NaN, (-Inf), Inf, 1, 0.50, 0.2, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==1))
    error('The standard deviation for eps_a has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 1, NaN, (-Inf), Inf, 4, 0.01, 2.0, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==2))
    error('The standard deviation for eps_d has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 2, NaN, (-Inf), Inf, 4, 0.01, 2.0, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==3))
    error('The standard deviation for eps_v has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 3, NaN, (-Inf), Inf, 4, 0.01, 2.0, NaN, NaN, NaN ];
if ~isempty(find(estim_params_.var_exo(:,1)==4))
    error('The standard deviation for eps_u has been specified twice in two concatenated ''estimated_params'' blocks. Depending on your intention, you may want to use the ''overwrite'' option or an ''estimated_params_remove'' block.')
end
estim_params_.var_exo = [estim_params_.var_exo; 4, NaN, (-Inf), Inf, 4, 0.01, 2.0, NaN, NaN, NaN ];
options_.MCMC_jumping_covariance = 'identity_matrix';
options_.bayesian_irf = true;
options_.datafile = 'nk_sticky_wage_data';
options_.graph_format = {'pdf'};
options_.irf = 20;
options_.mh_drop = 0.5;
options_.mh_jscale = 0.03;
options_.mh_nblck = 2;
options_.mh_replic = 20000;
options_.mode_check.status = true;
options_.mode_compute = 5;
options_.order = 1;
var_list_ = {'y';'pi';'pi_w';'i'};
oo_recursive_=dynare_estimation(var_list_);
options_.parameter_set = 'posterior_mean';
var_list_ = {'y';'pi';'pi_w';'i'};
oo_ = shock_decomposition(M_,oo_,options_,var_list_,bayestopt_,estim_params_);


oo_.time = toc(tic0);
disp(['Total computing time : ' dynsec2hms(oo_.time) ]);
if ~exist([M_.dname filesep 'Output'],'dir')
    mkdir(M_.dname,'Output');
end
save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'oo_', 'M_', 'options_');
if exist('estim_params_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'estim_params_', '-append');
end
if exist('bayestopt_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'bayestopt_', '-append');
end
if exist('dataset_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'dataset_', '-append');
end
if exist('estimation_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'estimation_info', '-append');
end
if exist('dataset_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'dataset_info', '-append');
end
if exist('oo_recursive_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'oo_recursive_', '-append');
end
if exist('options_mom_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'PS9_results.mat'], 'options_mom_', '-append');
end
if ~isempty(lastwarn)
  disp('Note: warning(s) encountered in MATLAB/Octave code')
end
